# Tarkov Loot Companion

A second-monitor helper for Escape from Tarkov. Take a screenshot of your stash or inventory and the page reads the item names and tells you which ones you still need for quests, the hideout and crafts, and what they're worth.

It runs entirely in your browser (Microsoft Edge or Google Chrome). Nothing to install, it never reads your keyboard, and it never touches the game or its files. It only looks at screenshots you take with Windows' own screenshot tool.

## Quick start (Windows)

1. Download the latest zip from the [Releases](../../releases) page (or click **Code > Download ZIP**) and extract it anywhere.
2. Double-click **Open Tarkov Loot Companion.bat**. It opens the page in its own Edge window. You can also just double-click `index.html` to open it in Edge or Chrome.
3. Drag the window to your second monitor and leave it visible (not minimized).
4. Click **Choose screenshot folder**:
   - Xbox Game Bar screenshots (Win+Alt+PrtScn): choose `Videos\Captures`
   - Full-screen screenshots (Win+PrtScn): choose `Pictures\Screenshots`

   If the browser asks, choose **Allow on every visit**.
5. In game, open your stash and take a screenshot. Results show up within a few seconds.

To change the screenshot key, press Win+G, click the gear icon, open **Shortcuts**, then change **Take screenshot**.

## What's in the folder

| File | What it does |
| --- | --- |
| `index.html` | The app itself. |
| `Open Tarkov Loot Companion.bat` | Opens the app in Edge with efficiency mode on (see below) and keeps the item picture pack up to date. |
| `Open without efficiency mode.bat` | Same, but leaves Edge at normal CPU priority. |
| `Download item pictures.bat` | Redownloads the item picture pack right away. Normally not needed. |
| `download-pictures.ps1` | The script the launchers use to fetch item pictures from tarkov.dev. |

## Tips

- **Full-screen screenshots include both monitors.** After the first one, open Settings, then Crop area, and drag a box over your game screen.
- If names are missed or junk shows up, adjust **Brightness cut-off** in Settings.
- A key that opens something for a quest gets the **Q** tag. Expand it to see the quest, the map and the step it's for. The links come from tarkov.dev, which can miss some keys.
- Items a quest gives you when you accept it are listed on its page in the **Search** tab. Scans don't flag them for that quest, or flag only what's still missing if it gives you fewer than it needs.
- Mark finished quests in the **Quests** tab and set built levels in the **Hideout** tab so needs you've already met are hidden. Setting the Gym to level 1 finishes the Defective Wall for you.
- After restarting your PC you may need to click **Resume watching** once.
- Screenshots pile up in the folder. Delete them whenever you like.
- Any resolution works (16:9, ultrawide, 16:10, 4:3, 5:4, stretched) at any UI scale. The app measures the inventory grid in each screenshot instead of assuming a size.
- Item labels are matched against the game's own label font (about 100 KB, downloaded once from jsdelivr.net, then kept). If it can't be downloaded, the app falls back to slower, less accurate text reading.
- Screenshots that don't show a stash, inventory or container say "No Tarkov inventory found" and aren't scanned. If that's wrong, click **Scan it anyway**.

## Seasonal flea market

With **Game mode** set to **PvP: seasonal**, the app follows Season 2's flea rules. PvP and PvE are unaffected.

- The flea starts closed, so values are trader prices. When it opens in game, set **Seasonal flea market** to **Open** in Settings > Item value.
- Took the No Flea Market modifier? Tick the box there and the app stays on trader prices.
- Prices from before Season 2 are ignored, and so are the usual per-item level limits and flea bans.
- Season 2's flea trades in euros, so flea prices show in euros with the rouble value beside them. The rouble value uses the rate traders use when they pay in euros (from tarkov.dev's data), so it can be compared with trader prices.

The season's start date and rules are in `SEASON`, near the top of the script in `index.html`.

## Efficiency mode

`Open Tarkov Loot Companion.bat` lowers Microsoft Edge's CPU priority after opening the app, so whenever the game and Edge both want the CPU, Windows serves the game first. It only changes Edge and lasts until Edge fully closes. Settings > Efficiency mode shows whether it's on.

## Item pictures

Some items share the same label in game (M62 ammo in 7.62x51 or .300 Blackout, loose or packed; Tushonka tins; helmet colours). To tell them apart, the launchers download those items' pictures from [tarkov.dev](https://tarkov.dev) in the background the first time (about 35 MB, saved as `pictures.js` next to `index.html`), check weekly for new items and redo them monthly. `pictures.js` is made on your PC and isn't part of this repository.

## Windows SmartScreen

Because the `.bat` files are downloaded from the internet, Windows may show "Windows protected your PC" the first time. Click **More info > Run anyway**, or right-click the zip before extracting, choose **Properties** and tick **Unblock**. You can read every launcher in a text editor first; they're only a few lines each.

## License

[MIT](LICENSE). Free to use, share and modify.

## Credits

- Item, quest, hideout and price data: [tarkov.dev](https://tarkov.dev)
- Text recognition: [Tesseract.js](https://github.com/naptha/tesseract.js)
- Label font (Bender) and label layout: downloaded at run time from [tarkov-dev-image-generator](https://github.com/the-hideout/tarkov-dev-image-generator), not included here

Not affiliated with or endorsed by Battlestate Games. Escape from Tarkov is a trademark of Battlestate Games.
