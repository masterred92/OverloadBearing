# Changelog

## 1.0.0
- First release: Lightning Overload counter for Elemental Shamans on WoW: Forever.
- OVERLOAD! flash on every bonus bolt.
- Bolt and Chain Overloads with your proc rate.
- Longest Overload streak and longest dry run.
- Overload, Lightning Bolt and Chain Lightning share after every fight.
- Learn mode for checking spell IDs and meter lines.
- Detection picks itself at login and every pull: the Lightning Overload buff when the game lets addons read it, else the proc's own cast event or the Lightning Bolt / Chain Lightning's cast time or cost; `/olb debug` shows which one is in use.
- Auto-learn: on the first proc the addon matches the real buff or cast by name and behaviour, saves its spell ID and uses it from then on; the built-in IDs stay as fallbacks. `/olb relearn` forgets what it learned.
- Default box width 280 px; short labels so fight, session and meter lines fit without an ellipsis. The headline uses the addon's accent colour.
- Fight and session counts, idle fade, compact mode, click-through, right-click menu and learn mode.
