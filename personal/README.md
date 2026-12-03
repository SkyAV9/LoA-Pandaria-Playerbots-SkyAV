# Personal server settings

Changes that are a matter of taste for this realm, kept apart from the bug fixes in `../custom-fixes`. Nothing here is a fix, and nothing here is run automatically: the server's updater only reads `sql/`.

With these files, the `custom-fixes` package and the project's own updates, the whole server setup can be rebuilt.

## world/xp-curve - slower levelling from 58 to 89

Raises the XP needed per level in `world.player_xp_for_level`: levels 58-69 x1.9, 70-79 x2.2, 80-89 x1.5 of stock; 1-57 unchanged. Applied 19 Nov 2026.

- **Apply XP Curve.bat** - only changes levels that still hold the stock value (or already the custom one); a level the project re-tunes later is left alone and reported.
- **Check XP Curve.bat** - read-only; shows each level as custom, stock or changed.
- **Revert XP Curve.bat** - puts the stock values back.

Run with the world server stopped and MySQL running; the change takes effect when the world server starts.

## world/halaa - Halaa (Nagrand) outdoor PvP on or off

Halaa was switched off on 13 Nov 2026 after it crashed the server, and switched back on on 1 Dec once the project fixed the crash (59251276). **Enable Halaa.bat** removes the switch-off; **Disable Halaa.bat** puts it back if the crash ever returns.

## config - settings in the config files

- `playerbots.conf` - the complete file as in use on 2 Dec 2026 (no passwords in it).
- `playerbots.conf.changes.txt` - only the 81 settings that differ from the project's template, with the template value next to each: bot count and level brackets, health thresholds, duel spots, PvP-safe areas, no bot guilds, alt-bot maintenance.
- `worldserver.conf.AuctionHouseBot-section.txt` - the auction house bot section of `worldserver.conf` as in use (the rest of that file holds database passwords and is deliberately not here).
- `worldserver.conf.AuctionHouseBot.changes.txt` - only the 29 auction house bot settings that differ from the template: stock amounts, price ratios, the buyer, and the include/exclude item lists.

To restore after a fresh install: copy `playerbots.conf` into the server folder, and copy the auction house bot lines into `worldserver.conf`. When the project adds new options, compare with the `.changes.txt` files instead of copying whole files.

The .bat launchers named above come with the zips handed out for each change; they are not kept in this repository.
