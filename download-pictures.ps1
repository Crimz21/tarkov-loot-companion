# Item picture pack for Tarkov Loot Companion: the in-game pictures of items that share a label with another item,
# so the app can tell them apart. Saved as pictures.js next to the app. Only downloads from tarkov.dev and doesn't
# touch the game.
#   -Auto  (used by the launchers): does nothing if the pack was checked in the last 7 days; otherwise fetches only
#          pictures of new items, and redoes all pictures once the pack is 30 days old (in case pictures changed).
#   -Full  (used by "Download item pictures.bat"): redoes all pictures now.
param([switch]$Auto, [switch]$Full)
$ErrorActionPreference = 'Stop'
$dir = Split-Path -Parent $MyInvocation.MyCommand.Path
$out = Join-Path $dir 'pictures.js'
$log = Join-Path $dir 'pictures-log.txt'
function Say($t, $c = 'Gray') { if (-not $Auto) { Write-Host $t -ForegroundColor $c } }
try {
  $existing = @{}; $made = $null; $checked = $null
  if (Test-Path $out) {
    $txt = [IO.File]::ReadAllText($out)
    foreach ($m in [regex]::Matches($txt, '"([0-9a-f]{24})":"([A-Za-z0-9+/=]+)"')) { $existing[$m.Groups[1].Value] = $m.Groups[2].Value }
    $mm = [regex]::Match($txt, "made:'(\d{4}-\d\d-\d\d)'"); if ($mm.Success) { $made = [datetime]$mm.Groups[1].Value }
    $mc = [regex]::Match($txt, "date:'(\d{4}-\d\d-\d\d)'"); if ($mc.Success) { $checked = [datetime]$mc.Groups[1].Value }
  }
  if (-not $made) { $made = $checked }
  if ($Auto -and $checked -and ((Get-Date) - $checked).TotalDays -lt 7) { exit 0 }
  $redo = $Full -or -not $made -or ((Get-Date) - $made).TotalDays -ge 30
  if ($redo) { $existing = @{}; $made = Get-Date }

  [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
  Add-Type -AssemblyName System.Net.Http
  Say "Tarkov Loot Companion - item picture pack" Cyan
  Say "Getting the item list from tarkov.dev..."
  $wc = New-Object Net.WebClient; $wc.Encoding = [Text.Encoding]::UTF8
  $en = $wc.DownloadString('https://json.tarkov.dev/regular/items_en')
  $groups = @{}   # item ids by their in-game label
  foreach ($m in [regex]::Matches($en, '"([0-9a-f]{24}) ShortName"\s*:\s*"((?:[^"\\]|\\.)*)"')) {
    $label = $m.Groups[2].Value
    if (-not $groups.ContainsKey($label)) { $groups[$label] = New-Object System.Collections.Generic.List[string] }
    $groups[$label].Add($m.Groups[1].Value)
  }
  $ids = @($groups.Values | Where-Object { $_.Count -gt 1 } | ForEach-Object { $_ }) | Sort-Object -Unique
  $todo = @($ids | Where-Object { -not $existing.ContainsKey($_) })
  Say ("{0} items share a label with another item; {1} pictures to download." -f $ids.Count, $todo.Count)

  $pics = @{}; foreach ($id in $ids) { if ($existing.ContainsKey($id)) { $pics[$id] = $existing[$id] } }
  $http = New-Object System.Net.Http.HttpClient; $http.Timeout = [TimeSpan]::FromSeconds(30)
  for ($i = 0; $i -lt $todo.Count; $i += 24) {
    $part = $todo[$i..([Math]::Min($i + 24, $todo.Count) - 1)]
    $tasks = @{}; foreach ($id in $part) { $tasks[$id] = $http.GetByteArrayAsync("https://assets.tarkov.dev/$id-grid-image.webp") }
    foreach ($id in $part) { try { $tasks[$id].Wait(); $pics[$id] = [Convert]::ToBase64String($tasks[$id].Result) } catch { } }
    if (-not $Auto) { Write-Progress -Activity "Downloading item pictures" -Status ("{0} of {1}" -f [Math]::Min($i + 24, $todo.Count), $todo.Count) -PercentComplete ([Math]::Min(100, 100 * ($i + 24) / $todo.Count)) }
  }
  if (-not $Auto) { Write-Progress -Activity "Downloading item pictures" -Completed }

  $sb = New-Object System.Text.StringBuilder
  [void]$sb.Append("// Item picture pack for Tarkov Loot Companion, made by download-pictures.ps1. Safe to delete.`n")
  [void]$sb.Append('window.TLC_PICS={')
  $first = $true
  foreach ($k in $pics.Keys) { if (-not $first) { [void]$sb.Append(',') }; $first = $false; [void]$sb.Append('"' + $k + '":"' + $pics[$k] + '"') }
  [void]$sb.Append("};`nwindow.TLC_PICS_INFO={date:'" + (Get-Date -Format 'yyyy-MM-dd') + "',made:'" + $made.ToString('yyyy-MM-dd') + "',count:" + $pics.Count + "};`n")
  $tmp = "$out.tmp"   # write to a temporary file first, so the app never sees a half-written pack
  [IO.File]::WriteAllText($tmp, $sb.ToString(), (New-Object Text.UTF8Encoding $false))
  Move-Item -Force $tmp $out
  Say ("Done: {0} pictures saved to pictures.js. The app picks them up on its next scan." -f $pics.Count) Green
} catch {
  "$(Get-Date -Format s)  $($_.Exception.Message)" | Out-File -Append -Encoding utf8 $log
  Say ("Something went wrong: " + $_.Exception.Message) Red
}
