-- SPDX-License-Identifier: MPL-2.0
-- Copyright (c) 2026 Hannes Weichselbaum
--
-- This Source Code Form is subject to the terms of the Mozilla Public
-- License, v. 2.0. If a copy of the MPL was not distributed with this
-- file, You can obtain one at https://mozilla.org/MPL/2.0/.

local _, addon = ...

-- Protected WoW clients may return secret strings for unit names.
-- Return nil so text selection uses a target-free line.
local function SafeUnitName(unit)
    local name = UnitName(unit)
    if type(issecretvalue) == "function" and issecretvalue(name) then
        return nil -- Select a target-free RP line instead of an awkward label.
    end
    return name
end


local SELF_ONLY = {
    TRANQUILITY=true, BARKSKIN=true, NATURES_GRASP=true,
    BEAR=true, CAT=true, TRAVEL=true, AQUATIC=true, MOONKIN=true, TREE=true, FLIGHT=true,
}
local FRIENDLY_OR_SELF = {
    MARK=true, THORNS=true, REJUVENATION=true, REGROWTH=true, HEALING_TOUCH=true, INNERVATE=true,
}
local FRIENDLY_ONLY = { REBIRTH=true }

local function ChooseArray(pool, targetName)
    if type(pool) ~= "table" or #pool == 0 then return nil end
    local usable = {}
    for _, text in ipairs(pool) do
        if type(text) == "string" and text ~= "" then
            local needsTarget = text:find("%s",1,true) ~= nil
            if not needsTarget or targetName then usable[#usable+1] = text end
        end
    end
    if #usable == 0 then return nil end
    local text = usable[math.random(#usable)]
    if targetName then text = text:gsub("%%s", function() return targetName end) end
    return text
end

local function ChooseText(pool, targetName)
    if type(pool) ~= "table" then return nil end
    if #pool > 0 then return ChooseArray(pool, targetName) end
    if targetName then
        local text = ChooseArray(pool.ziel, targetName)
        if text then return text end
    end
    local text = ChooseArray(pool.gruppe, targetName)
    if text then return text end
    return ChooseArray(pool.ziel, targetName)
end

local function FriendlyTargetName()
    if UnitExists("target") and UnitCanAssist("player", "target") then return SafeUnitName("target") end
end

-- Newly added actions use explicit target categories; older keys keep
-- their existing behavior and personal text overrides.
local ACTION_TARGET_MODES = {
    COWER = "S",
    RAVAGE = "E",
    TELEPORT_MOONGLADE = "S",
    BERSERK = "S",
    SHIFTING_POWER = "S",
    TRACK_HUMANOIDS = "S",
    HURRICANE = "S",
    ECLIPSE = "S",
    WILD_GROWTH = "S",
    NATURES_SWIFTNESS = "S",
    OMEN_OF_CLARITY = "S",
    SWIPE = "S",
    ENRAGE = "S",
    DASH = "S",
    PROWL = "S",
    FRENZIED_REGENERATION = "S",
    CHALLENGING_ROAR = "S",
    DEMORALIZING_ROAR = "S",
    SHAPE_SHIFT = "S",
    BLOOM = "F",
    REVIVE = "F",
    SWIFTMEND = "F",
    REMOVE_CURSE = "F",
    CURE_POISON = "F",
    ABOLISH_POISON = "F",
    REJUVENATING_BLOOM = "F",
    STARFIRE = "E",
    INSECT_SWARM = "E",
    FAERIE_FIRE = "E",
    FAERIE_FIRE_FERAL = "E",
    PRIMAL_BITE = "E",
    LACERATE = "E",
    SOOTHE_ANIMAL = "E",
    HIBERNATE = "E",
    POUNCE = "E",
    SHRED = "E",
    RAKE = "E",
    RIP = "E",
    FEROCIOUS_BITE = "E",
    CLAW = "E",
    MAUL = "E",
    BASH = "E",
    GROWL = "E",
    FERAL_CHARGE = "E",
}

local function ResolveTargetName(key)
    local mode = ACTION_TARGET_MODES[key]
    if mode == "S" then return nil end
    if mode == "F" then return FriendlyTargetName() end
    if mode == "E" then
        if UnitExists("target") and type(UnitCanAttack) == "function"
            and UnitCanAttack("player", "target") then
            return SafeUnitName("target")
        end
        return nil
    end
    if SELF_ONLY[key] then return nil end
    if FRIENDLY_OR_SELF[key] then return FriendlyTargetName() or SafeUnitName("player") end
    if FRIENDLY_ONLY[key] then return FriendlyTargetName() end
    if UnitExists("target") then return SafeUnitName("target") end
end

local function ResolvePersonalTargetName(key)
    -- Apply explicit rules to the new keys; keep historical personal behavior.
    if key == "COWER" or key == "RAVAGE" or key == "TELEPORT_MOONGLADE"
        or key == "BERSERK" or key == "SHIFTING_POWER" or key == "TRACK_HUMANOIDS" then
        return ResolveTargetName(key)
    end
    if SELF_ONLY[key] then return nil end
    if FRIENDLY_OR_SELF[key] then return FriendlyTargetName() or SafeUnitName("player") end
    if FRIENDLY_ONLY[key] then return FriendlyTargetName() end
    if UnitExists("target") then return SafeUnitName("target") end
end

function addon.BuildText(key)
    local personal = addon.db.personalTexts[key]
    if personal then
        local text = ChooseText(personal, ResolvePersonalTargetName(key))
        if text then return text end
    end

    local music = addon.ChooseMusicText and addon.ChooseMusicText(key)
    if music then return music end
    local targetName = ResolveTargetName(key)
    local race = addon.GetPlayerRaceToken()
    local lang = addon.GetOutputLanguage()
    local baseRace
    if race == "SkyborneHighOrder" or race == "SkyborneWindshaper" then
        baseRace = "Skyborne"
    end
    local useRacial = math.random(100) <= (addon.db and addon.db.racialTextChance or 40)
    local pool = (useRacial and addon.GetLocalePoolExact(lang, "racial", race, key))
        or (useRacial and baseRace and addon.GetLocalePoolExact(lang, "racial", baseRace, key))
        or addon.GetLocalePoolExact(lang, "texts", key)
        or (useRacial and addon.GetLocalePoolExact("deDE", "racial", race, key))
        or (useRacial and baseRace and addon.GetLocalePoolExact("deDE", "racial", baseRace, key))
        or addon.GetLocalePoolExact("deDE", "texts", key)
    return ChooseText(pool, targetName)
end

addon.ChooseStructuredText = ChooseText
