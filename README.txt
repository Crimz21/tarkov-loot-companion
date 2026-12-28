TARKOV LOOT COMPANION
=====================
No install needed. The only programs running next to Tarkov are Windows' own
screenshot tool and Microsoft Edge (or Chrome). The page never listens to your
keyboard and never touches the game.

START
1. Extract this zip, then double-click "Open Tarkov Loot Companion" (it opens the page
   in its own Edge window and then closes itself). You can also just
   double-click index.html to open it in Edge or Chrome.
2. Drag the window to your second monitor and leave it visible (not minimized).
3. Click "Choose screenshot folder":
   - Xbox Game Bar screenshots (Win+Alt+PrtScn): choose Videos\Captures
   - Full-screen screenshots (Win+PrtScn): choose Pictures\Screenshots
   If the browser asks, choose "Allow on every visit".
4. In game, open your stash and take a screenshot. Results appear within a
   few seconds.

CHANGING THE SCREENSHOT KEY
Press Win+G, click the gear icon, open Shortcuts, then change "Take screenshot".

TIPS
- Full-screen screenshots include both monitors. After the first one, go to
  Settings, then Crop area, and drag a box over your game screen.
- If names are missed or junk shows up, change Brightness cut-off in Settings.
- A key that opens something for a quest gets the Q tag. Click it to see the quest,
  the map and the step. The links come from tarkov.dev, which can miss some keys.
- Items a quest gives you when you accept it are listed on its page in the
  Search tab. Scans don't flag them for that quest, or flag only what's still
  missing if it gives you fewer than it needs.
- Mark finished quests in the Quests tab and set built levels in the Hideout
  tab, so needs you've already finished are hidden. Setting the Gym to level 1
  finishes the Defective Wall for you.
- After restarting your PC you may need to click "Resume watching" once.
- Screenshots pile up in the folder. Delete them whenever you like.
- Any resolution works: 16:9, ultrawide, 16:10, 4:3 or 5:4, stretched, and any UI scale.
  The app measures the inventory grid in each screenshot instead of assuming a size.
- Item labels are matched against the game's own label font (about 100 KB, downloaded once from
  jsdelivr.net, then kept). If it can't be downloaded, the app reads labels the slower, older way.
- Screenshots that don't show a stash, an inventory or a container (a video, the desktop,
  gameplay with the inventory closed) say "No Tarkov inventory found" and aren't scanned.
  If that's wrong, click "Scan it anyway".


SEASONAL FLEA MARKET (only with Game mode set to "PvP: seasonal")
The flea starts Season 2 closed, so values are trader prices. When it opens in game, go to
Settings, Item value, and set "Seasonal flea market" to Open. If you took the No Flea Market
modifier, tick that box instead. Prices from before Season 2 are ignored.
Flea prices show in euros with the rouble value beside them.

EFFICIENCY MODE (lets the game use the CPU first)
"Open Tarkov Loot Companion.bat" opens the app and then lowers Microsoft Edge's CPU priority,
so Tarkov always gets served first and the app uses leftover CPU. It never touches the game.
Don't want it? Open the app with "Open without efficiency mode.bat" instead.
Settings > Efficiency mode shows whether it's on for the current session.

ITEM PICTURES (for items that share a label)
Some items have the same label in game (M62 ammo: 7.62x51 or .300 Blackout, loose or packed; Tushonka tins;
helmet colours). The launchers download their pictures from tarkov.dev in the background the first time
(about 35 MB, saved as pictures.js), check weekly for new items and redo them monthly. The app then compares
each such item's picture, even rotated. "Download item pictures.bat" redoes them right away if ever needed.
