-- Overload Bearing: bonus bolts split by Lightning Bolt / Chain Lightning, streaks, dry runs, the meter line and
-- learn mode's record of what fires right after a bolt.
package.path = "./tests/?.lua;" .. package.path
local M = require("mock_wow")
M.install()
require("mock_spec").install(M)
local check = M.check
M.class = "SHAMAN"; M.trees = { { 375, "Elemental", 31 } }
M.readable()
local ns = M.loadAddon(".", "OverloadBearing"); local E, S = ns.E, ns.SPEC
M.fire("PLAYER_LOGIN")
M.combatStart()
M.cast(403); M.cast(408439)
M.cast(403); M.cast(408440)
M.cast(421); M.cast(408479)
M.cast(403); M.cast(403); M.cast(403); M.cast(403); M.cast(408439)
check(E.fight.lb == 6 and E.fight.cl == 1, "6 Lightning Bolts, 1 Chain Lightning")
check(E.fight.olb == 3 and E.fight.ocl == 1 and E.fight.gained == 4, "3 bolt Overloads, 1 chain Overload")
check(E.fight.streak == 3, "3 Overloads on back-to-back casts")
check(E.fight.dry == 3, "longest dry run: 3 casts")
check(S.CountsLine(E, E.fight):find("57%", 1, true), "rate 4 of 7 = 57%")
M.combatEnd({ { 408439, 400 }, { 403, 1200 }, { 421, 400 } }, 2000)
check(E.lastFight.groups.over == 400 and E.lastFight.groups.lb == 1200 and E.lastFight.groups.cl == 400, "Overload, bolt and chain meter lines")
check(E.lastFight.avg == 100, "average per Overload")
M.slash("/olb", "learn")
M.cast(403); M.cast(777777)
check(KennyOverloadBearingDB.learn.after[777777] == 1, "learn mode records an unknown spell right after a bolt")
M.done("test_OverloadBearing")
