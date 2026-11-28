# Overload Bearing: store text (CurseForge / Wago)

## Summary (under 100 characters)
Lightning Overload counter for Elemental Shamans: bonus bolts, streaks and their damage share.

## Description
**Overload Bearing** is a small Lightning Overload counter for Elemental Shamans on WoW: Forever.

Lightning Overload counter for Elemental Shamans: flashes OVERLOAD! on every bonus bolt, splits them by Lightning Bolt and Chain Lightning, tracks streaks and dry runs, then the Overload share from the game's own damage meter.

### How the numbers work
- Lightning Overload gives Lightning Bolt and Chain Lightning a 10/20/30% chance to cast a free half-damage copy on the same target.
- Every copy the client fires is counted, split by the spell that triggered it: **Bolt** Overloads and **Chain** Overloads, against your Bolt and Chain casts, with your proc rate.
- **Streak**: the most Overloads on back-to-back casts. **Dry**: the most casts in a row with no Overload.
- After combat: the Overload copies' share of your damage and their average, next to Lightning Bolt and Chain Lightning, from Blizzard's own damage meter.
- Overloads are free and can't be wasted, so there is no wasted count here. Learn mode (`/olb learn`) records what the client fires right after your bolts, so the Overload spell IDs can be checked in game.

Nothing is guessed: damage and healing come from Blizzard's own meter after the fight, because the game keeps them secret during it.

### Features
- OVERLOAD! flash on every bonus bolt
- Bolt and Chain Overloads with your proc rate
- Longest Overload streak and longest dry run
- Overload, Lightning Bolt and Chain Lightning share after every fight
- Learn mode for checking spell IDs and meter lines
- Fight and session counts that survive a reload
- Finds its own spell IDs on the first proc (by name and behaviour) and remembers them, nothing to set up
- Idle fade, compact strip, click-through and a right-click quick menu
- The box icon is original art made for this addon by Kenny's team. Sounds and the in-game frame textures are Blizzard's. No libraries to install.

### Slash commands
- `/olb` (or `/overload`): help
- `/olb test`: 10-second preview of the proc look
- `/olb lock` / `unlock`, `resetpos`, `scale 0.5-2`, `size <w> <h>`, `show` / `hide`
- `/olb sound every|spend|record|off`, `/olb soundfile theme|<name>`
- `/olb fade`, `compact`, `clickthrough`, `menu` (right-click the box for the same menu)
- `/olb meter`: what the damage meter shows for your last fight
- `/olb relearn`: forget the spell IDs the addon learned by itself (it finds them again on the next proc)
- `/olb learn`, `learn show`, `learn clear`: learn mode, records spell IDs, buffs and meter lines
- `/olb theme`, `debug`, `report`, `reset` (clears the session)
