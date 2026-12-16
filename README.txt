PRE-RELEASE NOTICE
This archive contains the Godot project source for Pirate Sea 0.40.0 Pre-release.
Open project.godot in Godot 4.7 or a compatible Godot 4.x version.
The project has not been run or exported in this environment. See CHANGELOG.txt and TEST_REPORT_0.40.0.txt for changes and validation limits.

PIRATE SEA — 0.40.0 PRE-RELEASE

Godot 4 project. Open project.godot in Godot 4.x to run. Part 2 expands Convoy Escort and adds optional story challenges to every mission in Chapter I.

FRIENDS — NO FRIENDS SERVER OR URL
- Open PROFILE -> FRIENDS. Each installation has a persistent PS-XXXXXXXX player ID.
- Enter your friend's ID and press ADD BY ID. Your friend receives an incoming request and can accept or decline it.
- Friend IDs, accepted friends and received requests are saved locally.
- A small UDP discovery channel on port 24569 sends friend requests, presence beacons and lobby invitations directly on the current local/VPN network. Presence updates every 8 seconds and expires after 22 seconds.
- To invite a friend, create a room as host, open the lobby's INVITE TO ROOM button and choose a saved friend. The invite automatically includes the six-character room code; accepting connects to the sender's detected Radmin VPN address when available, otherwise the packet source IP. No address needs to be typed.
- IMPORTANT: direct ID requests and invitations require both game clients to be running on the same local network or a VPN network that passes UDP broadcast. A normal Internet connection cannot deliver a friend request to an offline player by ID without some reachable relay/service. No friend backend or background service is included in this build.
- Existing six-character room-code discovery and direct-IP joining remain available. Gameplay still uses the existing ENet P2P connection and supports one host plus up to three guests (four players total).

CO-OP FIXES
- Minelayer sea mines are now included in host-to-client world-state sync and appear on the guest's screen; the host remains authoritative for collision and damage.
- Guests can trade with the synchronized merchant using a validated server RPC. Merchant purchase and shared-use state are synchronized.
- Storm lightning is sent immediately through a reliable visual RPC so the guest does not miss the short flash. Lightning visuals remain synchronized; the enemy visual state is synchronized to all clients.
- Enemy destruction, mine explosions, treasure bursts, power-up bursts, cannon muzzle flashes and enemy projectile launches are replicated as visual effects.
- Enemy-kill and chest coin rewards are synchronized to all participants. Secret Cove discovery checks the host and every guest, and any guest can request and collect the replicated Cove chests.
- Removed the dark edge vignette bars from the gameplay overlay to eliminate the transparent black frame.

NEW ENEMY FLEET
- Bastion: heavy support vessel; nearby enemy ships take reduced damage while it is alive. A blue shield aura marks its protection radius.
- Broadside Raider: fast strafing ship that fires a three-cannon spread.
- Ghost Clipper: phases out briefly and performs a short dash.
- Fire Bombardier: keeps distance and fires a three-shell incendiary spread.
- Harpooner: closes in and briefly slows the player with a harpoon.
- All three new enemy classes use dedicated ship textures and unlock in later waves.

ALLIED SHIP ART
- Added two new allied ships: Sunforged Frigate (repairs 8 HP every 12 seconds) and Phantom Corsair (automatically avoids one hit every 16 seconds, +8% speed). Both use dedicated ship textures.
- New dedicated textures are included for the three new enemy ships and two new allied ships. Standard ship and campaign starter boat are unchanged.

NETWORK PORTS
- UDP 24567: gameplay ENet connection.
- UDP 24568: existing six-character room discovery.
- UDP 24569: direct friend requests, presence and room invitations (same LAN/VPN broadcast network only).

LOCALIZATION
- Friend menu strings are available in Russian, English and Kazakh.


CONTROLS
- WASD / arrow keys: sail
- Mouse: aim
- Space / left mouse button: fire
- E: trade with a nearby trading ship
- Esc: pause / resume; use the pause menu to return to the main menu

PLAYER PROFILE & PROGRESSION
- Set a custom nickname in PLAYER PROFILE or leave it empty for a random sea nickname.
- Ship upgrades are saved locally.
- The main menu has a PROMO CODES screen. The code ИМБА sets every ship upgrade to level 5 and can be redeemed once per save.

MULTIPLAYER ROOMS
- Open NETWORK GAME and choose CREATE ROOM. The host receives a random 6-character room code.
- The host remains in the lobby after guests connect. The game starts when the host presses START GAME; the lobby shows the current count up to 4/4.
- The host can invite up to three other players. The room code remains visible during the voyage.
- Up to four players can play in one room: one host plus three guests. All players' positions, health, nicknames, active buffs and world interactions use separate peer IDs.
- For play over the Internet without a public relay, all players must join the same Radmin VPN network. On a same-LAN connection, room-code discovery can find the host automatically.
- Guests join by six-character room code or an invite from a saved friend. The invite supplies the host address automatically; there is no manual host-address field in the lobby.
- UDP port 24567 is used for gameplay. UDP port 24568 is used for local room-code discovery. UDP port 24569 is used for direct friend discovery and invites.
- No public matchmaking or relay server is included.

CO-OP SYNC
- The host is authoritative for enemy movement, spawning, enemy health and damage.
- All four players can damage the same enemy; its health bar is synchronized for every player.
- Enemies can target the closest ship. Each guest's damage and player state is relayed through the host to the other clients.
- Positions, names, HP, ship variants and active boosts for every participant are synchronized independently with interpolation.
- All players' cannon fire is shown to the other player.
- Enemy cannonball launches are sent from the host to the other players as visual-only projectiles. The host remains responsible for collision and damage, preventing duplicate hits.
- Active sea events, storm warnings/lightning visuals, event shipwreck/trading-ship visuals, treasures and power-ups are synchronized.

LOCALIZATION
- Russian, English and Kazakh are available in Settings.
- Russian main-menu ship upgrade button is labeled “Прокачка Корабля”.
- Network and promo-code screens have localized text.

LIMITATIONS
- The project still requires a real four-client Godot test to confirm network behavior on target computers and their LAN/Radmin VPN setup.
- Direct friend requests by ID and presence require both clients to be running on the same LAN/VPN broadcast network; global cross-Internet ID lookup requires a reachable relay/service, which is intentionally not included.

NEW IN ALPHA 0.15.1
- Double Coins temporarily doubles coin rewards from ship kills and treasure chests.
- Triple Shot is a rare permanent-for-this-voyage drop and can only be collected after Double Cannon.
- Invincibility is a very rare enemy drop that protects the ship for 30 seconds, including against storm strikes.
- Four separate lifetime achievements track 100, 250, 500 and 1,000 ships sunk.
- Removed the top-right X buttons and the always-visible controls strip; controls are now shown only in the pause menu.
- Replaced player, enemy and trading-ship artwork with a detailed ship fleet; each enemy type and the player have their own cannonball color.


STORY CAMPAIGN PROTOTYPE
- Added a separate STORY CAMPAIGN entry to the main menu; endless voyage remains available.
- Campaign structure currently contains 6 chapters and 30 sequential missions.
- Mission 1 has an opening briefing and a playable objective: sink 3 enemy ships.
- Completing a mission unlocks the next one; campaign progress is saved locally.
- The first pass reuses the existing naval combat system. The connected world map, fog-of-war region unlocking, branching choices, faction consequences, story scenes and later mission-specific objectives are planned for subsequent development.
- Missions 2–30 currently use placeholder briefings and escalating sink-count objectives; they are not yet fully authored story missions.


ALPHA 0.16.8 — CHAPTER I REWORK
- Only Chapter I is available in this build; Chapters II–VI remain locked.
- The original Edward / Thomas Rain story is retained and extended with extra dialogue.
- All ten Chapter I battles have five times as many enemies as their previous fleet layouts, with unique visual map landmarks. Edward's story boat remains capped at 50 HP.
- Ship portraits appear in the almanac fleet list; each boost and hindrance has an illustration.
- Treasure Echo removed; Ricochet Core and Reload Curse added.


PIRATE SEA 0.17.0 PART 2
- Convoy Escort now has three merchant ship roles: a fast courier (220 HP), a balanced merchant barge (260 HP) and an armored cargo galleon (320 HP, 20% damage reduction). Each has its own travel speed. At least two of the three ships must arrive.
- Press R while within 185 world units of a damaged convoy ship to repair it by 60 HP. There are three repairs for the whole run, with a 12-second shared cooldown. In P2P rooms the host validates and synchronizes repair requests.
- Convoy results include delivered/lost totals and a coin payout. Enemy ships stop targeting convoy vessels that have already arrived or been destroyed.
- Every Chapter I mission now has a distinct optional bonus objective. Completing it grants 75 extra coins; the regular mission goal and Edward's 50 HP cap are unchanged. Bonus conditions range from collecting chests to defeating particular enemy ship classes or preserving hull strength.
- Chapter I keeps its ten missions and unique mission maps. Chapters II–VI remain locked.

CONTROLS
- R: repair a nearby damaged convoy ship (Convoy Escort only).


ANDROID PORT — ALPHA 0.17.0
- Landscape mobile layout with adaptive viewport stretch.
- On-screen movement pad, hold-to-fire with nearest-enemy auto-aim, trade, convoy repair and pause buttons.
- The desktop controls remain active on desktop builds.
- Android export preset: see export_presets.cfg. Setup and limitations: see ANDROID_BUILD.txt.

ANDROID PORT — ALPHA 0.17.0
- Landscape mobile layout with adaptive viewport stretch.
- On-screen movement pad, hold-to-fire with nearest-enemy auto-aim, trade, convoy repair and pause buttons.
- Mobile HUD avoids covering the mission objective and teammate panel with touch controls.
- Desktop controls remain available on desktop builds.
- Android export preset: see export_presets.cfg. Build steps and limitations: see ANDROID_BUILD.txt.


0.40.0 PRE-RELEASE FOLLOW-UP
- Progressive hull damage visuals: cracks at several damage thresholds and subtle smoke at critical health.
- Capped ambient ocean layer with small fish and distant seabirds; follows the player and redraws at a limited rate.
- Chest reel pacing improved with smooth deceleration and staggered reward reveal. Rewards are rolled before animation; probabilities and amounts are unchanged.
- Godot runtime validation is still required.
