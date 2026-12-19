-- SPDX-License-Identifier: MPL-2.0
-- Copyright (c) 2026 Hannes Weichselbaum
--
-- This Source Code Form is subject to the terms of the Mozilla Public
-- License, v. 2.0. If a copy of the MPL was not distributed with this
-- file, You can obtain one at https://mozilla.org/MPL/2.0/.

local _, addon = ...
local L = addon.Console.L


-- Normalisiert Custom-Rassen von WoW Forever.
-- Der lokalisierte Rassenname wird bewusst mitgeprueft, falls der Beta-Client
-- fuer eine neue Rasse intern noch einen Legacy-Token liefert.
function addon.GetPlayerRaceToken()
    local localizedRace, raceToken = UnitRace("player")

    local function IsSkyborne(value)
        if type(value) ~= "string" then
            return false
        end
        local lowered = value:lower()
        return lowered:find("skyborne", 1, true) ~= nil
            or lowered:find("himmelsgebor", 1, true) ~= nil
    end

    if IsSkyborne(localizedRace) or IsSkyborne(raceToken) then
        -- Separate the two Forever Skyborne factions, preserving the neutral
        -- fallback for older clients that provide neither ID nor faction.
        local raceId = select(3, UnitRace("player"))
        if raceId == 95 then return "SkyborneHighOrder" end
        if raceId == 96 then return "SkyborneWindshaper" end
        if type(UnitFactionGroup) == "function" then
            local faction = UnitFactionGroup("player")
            if faction == "Alliance" then return "SkyborneHighOrder" end
            if faction == "Horde" then return "SkyborneWindshaper" end
        end
        return "Skyborne"
    end
    if raceToken == "Scourge" then
        return "Undead"
    end
    return raceToken
end

function addon.Notify(message, level)
    addon.Console.Notify(message, level)
end

function addon.ValidNumber(value, maximum)
    return type(value) == "number" and value == value
        and value >= 0 and value <= maximum and value % 1 == 0
end

function addon.InitializeDatabase()
    if DruidenRP_CharacterDB ~= nil and type(DruidenRP_CharacterDB) ~= "table" then
        addon.Notify(L("Ungültige gespeicherte Einstellungen; Standardwerte werden geladen.", "Invalid saved settings; loading defaults.", "Réglages enregistrés invalides ; chargement des valeurs par défaut."), "warning")
        DruidenRP_CharacterDB = nil
    end
    DruidenRP_CharacterDB = DruidenRP_CharacterDB or {}
    local db = DruidenRP_CharacterDB
    for _, key in ipairs({ "textChance", "racialTextChance", "cooldown" }) do
        local maximum = (key == "textChance" or key == "racialTextChance") and 100 or 3600
        if db[key] ~= nil and not addon.ValidNumber(db[key], maximum) then
            addon.Notify(L("Ungültiger Wert für ", "Invalid value for ", "Valeur invalide pour ") .. key .. L("; Standardwert wird geladen.", "; loading default.", " ; chargement de la valeur par défaut."), "warning")
            db[key] = nil
        end
        if db[key] == nil then
            db[key] = addon.defaults[key]
        end
    end
    if db.chatChannel ~= nil and not addon.channels[db.chatChannel] then
        addon.Notify(L("Ungültiger Chatkanal; Standardkanal wird geladen.", "Invalid chat channel; loading default.", "Canal invalide ; chargement du canal par défaut."), "warning")
        db.chatChannel = nil
    end
    db.chatChannel = db.chatChannel or addon.defaults.chatChannel
    db.chatChannelVersion = 1
    if db.personalTexts ~= nil and type(db.personalTexts) ~= "table" then
        addon.Notify(L("Ungültige eigene Texte; Textsammlung wird zurückgesetzt.", "Invalid personal texts; text collection reset.", "Textes personnels invalides ; collection réinitialisée."), "warning")
        db.personalTexts = nil
    end
    db.personalTexts = db.personalTexts or {}
    if db.outputLanguage ~= nil and not addon.outputLanguages[db.outputLanguage] then
        addon.Notify(L("Ungültige Ausgabesprache; Deutsch wird verwendet.", "Invalid output language; using German.", "Langue de sortie invalide ; utilisation de l’allemand."), "warning")
        db.outputLanguage = nil
    end
    db.outputLanguage = db.outputLanguage or addon.defaults.outputLanguage
    for key, range in pairs({ambientChance={0,100}, ambientMinInterval={30,3600}, ambientMaxInterval={30,7200}}) do
        local value = db[key]
        if type(value) ~= "number" or value ~= value or value % 1 ~= 0 or value < range[1] or value > range[2] then
            db[key] = addon.defaults[key]
        end
    end
    if db.ambientMaxInterval < db.ambientMinInterval then db.ambientMaxInterval = db.ambientMinInterval end
    if type(db.musicEnabled) ~= "boolean" then db.musicEnabled = false end
    if not addon.ValidNumber(db.musicChance, 100) then db.musicChance = 15 end
    if type(db.ambientEnabled) ~= "boolean" then db.ambientEnabled = addon.defaults.ambientEnabled end
    if type(db.ambientInCombat) ~= "boolean" then db.ambientInCombat = addon.defaults.ambientInCombat end
    addon.runtimeOutputLanguage = db.outputLanguage
    addon.db = db
end
