PIRATE SEA 0.46.0 — NEW MODES PREVIEW (SOURCE PROJECT)
====================================================

WHAT THIS PACKAGE CONTAINS
--------------------------
This is a Godot source-project update that adds three new modes, their network
rules, their UI artwork, mode achievements, unlockable profile avatars and
achievement frames. It also includes a verification checklist and technical
notes. The project is intended to be opened in Godot 4.7, matching the engine
feature version declared by the supplied project.godot.

IMPORTANT SOURCE-VERSION NOTE
-----------------------------
The uploaded archive was named Pirate Sea 0.45.0, and it contained an Android
APK named Pirate_Sea_0.45.0.apk. However, the editable Godot project inside that
archive is stored in a folder named Pirate_Sea_0.40.0_PreRelease and its source
changelog ends at 0.40.0. The contents of the 0.45.0 APK are compiled and were
not available as matching editable scripts in the archive.

For that reason, this 0.46.0 preview is built on the editable 0.40.0 source
that was actually supplied. The original 0.45.0 APK and the original PCK are
kept unchanged in reference_builds/ and are included only as references. This
package does NOT claim to merge unknown code changes that may exist only inside
the compiled 0.45.0 APK.

NEW MODES
---------
1. PvP Battles
   * Designed for 2–4 captains in an online room.
   * Each captain starts with three lives.
   * The first captain to seven takedowns wins; otherwise the match is decided
     by the score when the four-minute timer ends, or when only one captain
     remains alive.
   * The host validates hit requests against the last synchronized ship
     positions and performs authoritative damage, life, respawn and score
     updates. Competitive cannonballs are visual-only locally; hits are
     resolved by the host.
   * A respawn grants two seconds of spawn protection.

2. Monster Hunt
   * Supports solo play and online cooperative play for up to four players.
   * The first implemented hunt is a three-phase Kraken encounter.
   * Kraken health scales with the number of participants.
   * The room host owns the boss state and synchronizes its position, HP,
     phase, tentacle state and attack-warning data to clients.
   * Client hits on the network replica are sent to the host for validation;
     clients do not independently reduce the authoritative boss HP.
   * In network hunts, a downed player can spectate while teammates continue.
     If every participant is down, the hunt is marked as failed.

3. Last Captain
   * Designed for 2–4 captains in an online room.
   * Each captain has one life and cannot respawn.
   * A visible storm boundary shrinks over a three-minute match.
   * Ships outside the safe zone receive periodic damage.
   * The last captain remaining inside the storm wins. A complete wipe is
     recorded as a draw.

NETWORK MODEL
-------------
The three modes use the existing ENet multiplayer setup in the project. There
is no dedicated game server added by this update. The room host is authoritative
for competitive damage and the Kraken boss state; players join through the
existing room/lobby flow. For LAN testing, both devices should use the same
Wi-Fi network or hotspot and one device should host the room.

ACHIEVEMENTS, AVATARS AND FRAMES
-------------------------------
Twelve achievements have been added: four for PvP, four for Monster Hunt and
four for Last Captain. Every new achievement unlocks one matching avatar and
one matching frame. The profile collection grows from 20 to 32 avatars, and the
frame metadata grows from 28 to 40 entries. New achievement emblems, avatars,
frames and the three mode illustrations are located under textures/.

The new mode statistics are saved alongside the existing statistics:
PvP matches, PvP wins, PvP takedowns, hunt attempts, defeated monsters, Last
Captain matches and Last Captain wins.

HOW TO OPEN AND TEST
--------------------
1. Open project.godot in Godot 4.7.
2. Let the editor import the newly added PNG textures. The new PNGs do not ship
   with generated .godot/imported cache files; Godot creates those during import.
3. Run the project and open Play / Game Modes.
4. Test Monster Hunt solo first.
5. For online tests, create a room on one device and join it from another device
   on the same Wi-Fi/hotspot. The host chooses PvP, Monster Hunt or Last Captain
   in the room mode selector and starts the match.
6. Confirm that each device uses the same game build and project version.

MANUAL NETWORK TESTS TO PERFORM BEFORE RELEASE
----------------------------------------------
* PvP: two-player and four-player rooms, all players firing, three deaths,
  respawn protection, score-to-seven, timer expiry, host leaving and guest
  leaving.
* Monster Hunt: host and guest both damaging the body and tentacles, phase
  changes syncing, boss HP scaling with player count, one player being downed,
  all players being downed, host disconnect during a hunt.
* Last Captain: storm radius syncing, damage outside the ring, one player
  eliminated, last survivor win, simultaneous final elimination/draw, timer
  expiry and disconnects.
* Profile: unlock one achievement from each mode, restart the game, confirm
  that its avatar and frame remain unlocked, equip both, and verify the profile
  on a fresh save.
* Localization: switch between Russian, English and Kazakh and inspect all new
  menus, achievement titles, profile names and match results.

BUILD STATUS / LIMITATIONS
--------------------------
The source edits and asset generation are included, but this environment did
not have the Godot editor/runtime available. Therefore the project has NOT
been opened in Godot, run, exported or tested on Android/PC in this session.
No updated APK is included. The old APK in reference_builds is the original
0.45.0 binary and is not the build produced by these source changes.

The PvP and Last Captain modes use host-side line-of-fire hit checks rather
than replicated physical cannonball collision between player ships. This is
intentional for authoritative hit resolution, but it still requires live
multi-device testing to tune latency, hit width and balance. The Monster Hunt
currently uses the Kraken encounter as its implemented boss; more distinct
monster types can be added in a later content pass.
