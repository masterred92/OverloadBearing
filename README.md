# Overload Bearing

`/olb history` shows recent observed proc and meter history. Unavailable readings remain unknown.

[![MasterRed](https://img.shields.io/badge/MasterRed-Play%20smarter%20%7C%20Know%20more-DB353A?labelColor=141416)](https://github.com/masterred92) ![WoW: Forever](https://img.shields.io/badge/WoW%3A%20Forever-Interface%2016001-C8A165?labelColor=141416) ![Independent developer](https://img.shields.io/badge/Independent-Developer-E7E7EA?labelColor=141416)

**Count Lightning Overload procs, streaks and damage contribution.**

[Download on CurseForge](https://www.curseforge.com/wow/addons/overload-bearing) · [Explore MasterRed addons](https://github.com/masterred92)

## Quick start

1. Install the WoW: Forever version from CurseForge.
2. Enable the addon at character selection and enter the game on the appropriate class.
3. Type `/olb test` to preview the alert; see the slash commands below for configuration.

## Overview

Lightning Overload counter for Elemental Shamans: flashes OVERLOAD! on every bonus bolt, splits them by Lightning Bolt and Chain Lightning, tracks streaks and dry runs, then the Overload share from the game's own damage meter.

Made for **WoW: Forever** (client 1.60.1, Interface 16001). It only shows for a Shaman; the colours and alert sound follow the talent tree you have the most points in.

## How the numbers work
- Lightning Overload gives Lightning Bolt and Chain Lightning a 10/20/30% chance to cast a free half-damage copy on the same target.
- Every copy the client fires is counted, split by the spell that triggered it: **Bolt** Overloads and **Chain** Overloads, against your Bolt and Chain casts, with your proc rate.
- **Streak**: the most Overloads on back-to-back casts. **Dry**: the most casts in a row with no Overload.
- After combat: the Overload copies' share of your damage and their average, next to Lightning Bolt and Chain Lightning, from Blizzard's own damage meter.
- Overloads are free and can't be wasted, so there is no wasted count here. Learn mode (`/olb learn`) records what the client fires right after your bolts, so the Overload spell IDs can be checked in game.

Damage and healing numbers are never guessed: in combat the game keeps them secret from addons, so they are read from Blizzard's own meter once the fight ends. If a number can't be read, the box says so.

## Features
- OVERLOAD! flash on every bonus bolt
- Bolt and Chain Overloads with your proc rate
- Longest Overload streak and longest dry run
- Overload, Lightning Bolt and Chain Lightning share after every fight
- Learn mode for checking spell IDs and meter lines
- Fight and session counts, saved between sessions (`KennyOverloadBearingDB`)
- Finds its own spell IDs: on the first proc it matches the real buff or cast by name and behaviour and saves it, so nothing needs setting up
- Idle fade, compact strip, click-through when locked, right-click quick menu
- The box icon is original art made for this addon by Kenny's team. Sounds and the in-game frame textures are Blizzard's.

## Slash commands
- `/olb` (or `/overload`): help
- `/olb test`: 10-second preview of the proc look
- `/olb lock` / `unlock`, `resetpos`, `scale 0.5-2`, `size <w> <h>`, `show` / `hide`
- `/olb sound every|spend|record|off`, `/olb soundfile theme|<name>`
- `/olb fade`, `compact`, `clickthrough`, `menu` (right-click the box for the same menu)
- `/olb meter`: what the damage meter shows for your last fight
- `/olb relearn`: forget the spell IDs the addon learned by itself (it finds them again on the next proc)
- `/olb learn`, `learn show`, `learn clear`: learn mode, records spell IDs, buffs and meter lines
- `/olb theme`, `debug`, `report`, `reset` (clears the session)

## Development
`tests/run.sh <path to wow-ui-source, forever branch>` runs `luac -p`, luacheck, the locale check, the mock-client tests and the checks against Blizzard's Forever API docs.

## License
MIT, see [LICENSE](LICENSE).

## More from MasterRed

- [Gale Count](https://github.com/masterred92/GaleCount)
- [Total Eclipse](https://github.com/masterred92/TotalEclipse)
- [Complete addon collection](https://github.com/masterred92)

Independent project; not affiliated with Blizzard Entertainment.
