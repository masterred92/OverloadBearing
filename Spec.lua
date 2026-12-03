-- Overload Bearing: Lightning Overload counter for Elemental Shamans on WoW: Forever. Written from scratch (MIT).
--
-- Forever's talent (wowforeverbuilder, client text; hotfix 2026-11-02): Lightning Bolt and Chain Lightning have a
-- 10/20/30% chance to cast a second, similar spell on the same target at no cost, for half damage and no threat.
-- Client data (wago.tools db2, build 1.60.1.71037): talent 408438. The client lists ten extra Lightning Bolt spells
-- (408439-408443, 408472-408475, 408477) and four extra Chain Lightning spells (408479, 408481, 408482, 408484) next to
-- the normal ranks, the same shape as Windfury's proc spell. They are treated as the Overload copies. Learn mode
-- (/olb learn) records what the client really fires right after your bolts, so this can be confirmed in game.
local _, ns = ...
local L = ns.Core.L
local S = {}
ns.SPEC = S

S.id, S.title, S.class, S.specSkillLine = "OverloadBearing", "Overload Bearing", "SHAMAN", 375
S.global, S.db = "KennyOverloadBearing", "KennyOverloadBearingDB"
S.slash = { "/olb", "/overload" }
S.frameIcon = "Interface\\Icons\\Spell_Nature_Lightning"
S.LB = { 403, 529, 548, 915, 943, 6041, 10391, 10392, 15207, 15208 }
S.CL = { 421, 930, 2860, 10605 }
S.OVER_LB = { 408439, 408440, 408441, 408442, 408443, 408472, 408473, 408474, 408475, 408477 }
S.OVER_CL = { 408479, 408481, 408482, 408484 }
local casts = {}
for _, id in ipairs(S.OVER_LB) do casts[#casts + 1] = id end
for _, id in ipairs(S.OVER_CL) do casts[#casts + 1] = id end
S.proc = { casts = casts, instant = true, learnCast = "after" } -- auto-learn: a same-name cast right after your bolt
S.counters = { "lb", "cl", "olb", "ocl", "streak", "dry" }
S.meter = { type = "damage", main = "over", avgOf = "gained", mainName = L["Overload"],
  groups = { { key = "over", label = L["Overload"], ids = casts, byName = false },
             { key = "lb", label = L["Bolt"], ids = S.LB, show = true },
             { key = "cl", label = L["Chain"], ids = S.CL, show = true } } }
S.text = { up = L["OVERLOAD!"], spent = L["OVERLOAD!"], wasted = L["OVERLOAD!"], waiting = L["Waiting for Overload..."],
  gainedL = L["Overloads"], spentL = L["casts"], classOnly = L["this box only shows on a Shaman."],
  noLine = L["No Overload meter line: counting procs only."] }
S.sounds = { bolt = 568516, thunder = 568049, water = 569133 }
S.theme = { frame = "2F8FE8", title = "D6EEFF", accent = "BFE6FF", bg = { 0.02, 0.04, 0.08 }, sound = 568516, order = { 375, 373, 374 },
  trees = { [375] = { accent = "BFE6FF", sound = 568516 }, [373] = { accent = "3FA9FF", sound = 568049 },
            [374] = { accent = "2EC8C0", sound = 569133 } } }

local LB, CL, OLB, OCL = {}, {}, {}, {}
for _, id in ipairs(S.LB) do LB[id] = true end
for _, id in ipairs(S.CL) do CL[id] = true end
for _, id in ipairs(S.OVER_LB) do OLB[id] = true end
for _, id in ipairs(S.OVER_CL) do OCL[id] = true end
S.known, S.learnAfter = {}, {}
for id in pairs(LB) do S.known[id], S.learnAfter[id] = true, true end
for id in pairs(CL) do S.known[id], S.learnAfter[id] = true, true end
for id in pairs(OLB) do S.known[id] = true end
for id in pairs(OCL) do S.known[id] = true end

-- streak: Overloads on back-to-back casts. dry: the most casts in a row with no Overload.
local run, dryRun = 0, 0
local function best(E, key, v)
  if v > (E.fight[key] or 0) then E.fight[key] = v end
  local s = E.Session(); if s and v > (s[key] or 0) then s[key] = v end
end

function S.OnFightStart() run, dryRun = 0, 0 end
function S.OnFightClosing(E) best(E, "dry", dryRun) end

function S.OnProcCast(E, spellID)
  E.Gain(1, "cast")
  E.Bump((OCL[spellID] or E.Like(spellID, 421)) and "ocl" or "olb")
  best(E, "dry", math.max(0, dryRun - 1)) -- the cast that just overloaded ends the dry run
  run = (dryRun <= 1 and run > 0) and run + 1 or 1
  dryRun = 0
  best(E, "streak", run)
end

function S.OnCast(E, spellID)
  if LB[spellID] or CL[spellID] then
    E.Bump(LB[spellID] and "lb" or "cl")
    if dryRun >= 1 then run = 0 end -- a whole cast went by with no Overload
    dryRun = dryRun + 1
  end
end

local function rate(o, c) return c > 0 and ("%d%%"):format(math.floor(o / c * 100 + 0.5)) or "-" end
function S.CountText(_, t) return tostring(t.gained or 0) end
function S.CountsLine(_, t)
  local c = (t.lb or 0) + (t.cl or 0)
  return ("%d %s / %d %s (%s)"):format(t.gained or 0, L["Overloads"], c, L["casts"], rate(t.gained or 0, c))
end
function S.FightLine(_, f)
  return ("|cffffd100%s:|r %d/%d  |cffffd100%s:|r %d/%d  %s %d  %s %d"):format(L["Bolt"], f.olb or 0, f.lb or 0,
    L["Chain"], f.ocl or 0, f.cl or 0, L["streak"], f.streak or 0, L["dry"], f.dry or 0)
end
function S.StateLines() return { "Overload copies watched: " .. #casts .. " spell IDs (learn mode confirms them)" } end
