# Pirate Sea 0.46.0 — new modes and reward design

## PvP Battles

**Players:** 2–4, online room. **Round:** 4 minutes or first to 7 takedowns.
Each ship has 3 lives. When health reaches zero, the player loses one life and
is moved to a separated spawn point. The respawned ship receives 2 seconds of
protection. When a captain runs out of lives, that player is eliminated. If
only one captain remains, the match ends immediately; otherwise, the timer
chooses the winner by takedowns, remaining lives and remaining HP.

PvP uses the existing directional cannon aiming. Locally rendered cannonballs
are cosmetic in this mode. The shooter sends the claimed muzzle point, firing
direction and damage to the host. The host checks that the muzzle is near the
sender's last synchronized position, checks a line segment against other
captains' synchronized ship positions, then applies damage and score. This
keeps the result consistent across clients and avoids trusting a guest's local
collision result.

## Monster Hunt

**Players:** 1–4, solo or cooperative online. The current encounter is a large
three-phase Kraken. Tentacles can be disabled separately; body damage is
handled by the existing boss script. Boss HP increases with each extra player.
The host owns the live boss and sends position, HP, phase, tentacle health and
attack telegraph state to clients. Clients create a visual/collision replica;
hitting the replica sends a damage request back to the host. The host validates
the sender, distance and request rate before applying the hit.

In online mode, a player who reaches zero HP is locked down rather than
forcing the entire room to exit to the defeat screen. Teammates can finish the
boss. If every connected participant is down, the hunt fails. Successful
completion grants the team reward and increments each local profile's hunt
statistics. A failed solo hunt is recorded and shown in the dedicated hunt result panel; other single-player modes keep their normal defeat flow.

## Last Captain

**Players:** 2–4, online room. **Round:** 3 minutes, one life, no respawns. A
large circular safe zone appears in the sea and steadily contracts around the
arena center. Every second, ships outside the zone receive damage. The host
updates the safe radius and competitive state for all clients. The last living
captain wins. If all captains are eliminated in the same round, the match is a
draw.

## New achievements and unlocks

| Achievement | Requirement | Unlocks |
|---|---|---|
| First Duel | Complete 1 PvP match | Blue Banner Duelist + First Challenge Frame |
| Broadside Champion | Win 1 PvP match | Scarlet Corsair + Victory Broadside Frame |
| Admiral of the Arena | Win 10 PvP matches | Golden Fleet Admiral + Admiral's Crown |
| Fleet Breaker | Sink 25 ships in PvP | Silver Veteran + Steel Glory |
| Abyss Hunter | Defeat 1 sea monster | Abyss Hunter + Hunter's Frame |
| Tidebreaker | Defeat 3 sea monsters | Tidecaller + Tide Trident |
| Kraken Bane | Defeat 10 sea monsters | Kraken Conqueror + Kraken Eye |
| Abyssal Legend | Defeat 25 sea monsters | Abyssal Warden + Abyssal Seal |
| Last Flag | Win Last Captain once | Last Flagship + Last Flag Frame |
| Crimson Survivor | Win Last Captain 3 times | Crimson Storm Captain + Crimson Tempest |
| Survivor King | Win Last Captain 10 times | King of Survivors + Survivor's Crown |
| Lord of the Last Sea | Win Last Captain 25 times | Legend of the Last Sea + Lord of the Last Sea frame |

## Visual assets

- `textures/modes/`: three mode card illustrations.
- `textures/achievements/`: 12 new achievement medallions.
- `textures/avatars/avatar_21.png` through `avatar_32.png`: 12 new pixel-art
  captain portraits.
- `textures/frames/`: 12 transparent ornate frame overlays matching the
  achievements above.

All the new profile unlocks are awarded by the achievement system, so the
avatar and frame become available from the same achievement reward event.
