-- SPDX-License-Identifier: MPL-2.0
-- Copyright (c) 2026 Hannes Weichselbaum
--
-- This Source Code Form is subject to the terms of the Mozilla Public
-- License, v. 2.0. If a copy of the MPL was not distributed with this
-- file, You can obtain one at https://mozilla.org/MPL/2.0/.

local _, addon = ...

-- A missing/invalid setting keeps the historical personal-first behavior.
function addon.GetPersonalTextChance()
    local chance = type(addon.db) == "table" and addon.db.personalTextChance
    if type(chance) ~= "number" or chance ~= chance or chance < 0 or chance > 100
        or chance ~= math.floor(chance) then return 100 end
    return chance
end

-- Selection only: never send chat, bypass a gate or change a pool.
-- In mixed mode, an unavailable preferred source falls back to the other.
function addon.SelectPersonalOrStandard(personal, standard)
    local chance = addon.GetPersonalTextChance()
    if chance == 0 then return standard() end
    if chance == 100 or math.random(100) <= chance then
        local line = personal()
        if line then return line end
        return standard()
    end
    local line = standard()
    if line then return line end
    return personal()
end

-- Multiword command leaves existing custom PERSONAL keys callable.
function addon.HandlePersonalChanceCommand(command, argument, slash)
    if command ~= "personal" then return false end
    local op, value = (argument or ""):match("^%s*(%S*)%s*(.-)%s*$")
    if op:lower() ~= "chance" then return false end
    if type(addon.db) ~= "table" then return true end
    local L = addon.Console.L
    if value ~= "" then
        local chance = tonumber(value)
        if not chance or chance ~= chance or chance < 0 or chance > 100
            or chance ~= math.floor(chance) then
            addon.Notify(L("Benutzung: ", "Usage: ", "Utilisation : ") .. slash .. " personal chance 0-100", "error")
            return true
        end
        addon.db.personalTextChance = chance
    end
    addon.Notify(string.format(L("Persönliche Textpriorität: %d%%", "Personal text priority: %d%%",
        "Priorité des textes personnels : %d%%"), addon.GetPersonalTextChance()))
    return true
end



-- Optional locale-specific, per-character overrides. Do not initialize,
-- migrate or delete stored maps: missing/malformed values simply fall back.
function addon.GetLocalizedPersonalTexts()
    local db = addon.db
    if type(db) ~= "table" or type(db.personalTextsByLocale) ~= "table" then return nil end
    local lang = addon.GetOutputLanguage and addon.GetOutputLanguage() or db.outputLanguage
    if lang ~= "deDE" and lang ~= "enUS" and lang ~= "frFR" then lang = "deDE" end
    local pools = db.personalTextsByLocale[lang]
    if type(pools) == "table" then return pools end
end

function addon.GetPersonalTextKeys()
    local result = {}
    local function collect(pools)
        if type(pools) ~= "table" then return end
        for key, pool in pairs(pools) do
            if type(key) == "string" and key:match("^[A-Z][A-Z0-9_]*$") and type(pool) == "table" then
                result[key] = true
            end
        end
    end
    collect(addon.db and addon.db.personalTexts)
    collect(addon.GetLocalizedPersonalTexts())
    return result
end

local function readableName(value)
    if type(issecretvalue) == "function" and issecretvalue(value) then return nil end
    if type(value) == "string" and value ~= "" and not value:find("[%c|]") then return value end
end

-- Validate each localized line before random selection. Legacy class pools
-- keep their established rendering and routing unchanged.
local function choosePersonalLine(pool, target, pet)
    if type(pool) ~= "table" then return nil end
    target, pet = readableName(target), readableName(pet)
    local valid = {}
    local function choose(lines, name)
        if type(lines) ~= "table" then return nil end
        valid = {}
        for _, line in ipairs(lines) do
            if type(line) == "string" and not line:find("[%c|]") then
                local missing = false
                local value = line:gsub("%%([%%a-zA-Z])", function(token)
                    if token == "%" then return "%" end
                    if token == "s" and name then return name end
                    if token == "p" and pet then return pet end
                    missing = true
                    return ""
                end)
                local first, last = value:sub(1,1) == "*", value:sub(-1) == "*"
                local payload = first and last and value:sub(2,-2) or value
                payload = payload:match("^%s*(.-)%s*$")
                if not missing and first == last and payload ~= "" and #(first and last and payload or value) <= 255
                    and not value:find("[%c|]") and payload:sub(1,1) ~= "/" then
                    valid[#valid+1] = value
                end
            end
        end
        if #valid > 0 then return valid[math.random(#valid)] end
    end
    return choose(pool, target) or (target and choose(pool.ziel, target))
        or choose(pool.gruppe, target) or choose(pool.ziel, nil)
end

function addon.GetLocalizedPersonalText(key, target, pet)
    local pools = addon.GetLocalizedPersonalTexts()
    return pools and choosePersonalLine(pools[key], target, pet) or nil
end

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
    local function personalText()
        local localized = addon.GetLocalizedPersonalText(key, ResolveTargetName(key))
        if localized then return localized end
        local personal = addon.db.personalTexts[key]
        if personal then
            local text = ChooseText(personal, ResolvePersonalTargetName(key))
            if text then return text end
        end
    end
    local function standardText()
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
    return addon.SelectPersonalOrStandard(personalText, standardText)
end

addon.ChooseStructuredText = ChooseText
