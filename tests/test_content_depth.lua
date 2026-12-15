-- SPDX-License-Identifier: MPL-2.0
local addon = {}
for line in io.lines("DruidenRP.toc") do
    local path = line:gsub("\\","/")
    if path:match("^locales/.*%.lua$") then
        assert(loadfile(path))("DruidenRP", addon)
    end
end
local languages = {"deDE","enUS","frFR"}
local races = {"NightElf","Tauren","Skyborne","SkyborneHighOrder","SkyborneWindshaper"}
local forms = {"COWER","RAVAGE","BERSERK","SHIFTING_POWER","TRACK_HUMANOIDS","BEAR","CAT","TRAVEL","AQUATIC","MOONKIN","TREE","FLIGHT","FAERIE_FIRE_FERAL","PRIMAL_BITE","LACERATE","POUNCE","SHRED","RAKE","RIP","FEROCIOUS_BITE","CLAW","MAUL","SWIPE","BASH","GROWL","ENRAGE","DASH","PROWL","FRENZIED_REGENERATION","CHALLENGING_ROAR","FERAL_CHARGE","DEMORALIZING_ROAR","SHAPE_SHIFT"}
local formSet = {}
for _,k in ipairs(forms) do formSet[k]=true end
local generic = {deDE="Die Wildnis antwortet auf meinen Ruf.",enUS="The wilds answer my call.",frFR="La nature repond a mon appel."}
local function isEmote(s) return s:sub(1,1)=="*" and s:sub(-1)=="*" end
local function pool(lines, minimum, target)
    assert(type(lines)=="table" and #lines>=minimum,"pool depth")
    for _,s in ipairs(lines) do
        assert(type(s)=="string" and #s>0 and #s<=255 and not s:find("[%c|]"),s)
        assert((s:sub(1,1)=="*")==(s:sub(-1)=="*"),s)
        assert(not s:gsub("%%[%%s]",""):find("%%"),s)
        assert(target or not s:find("%s",1,true),s)
    end
end
for _,lang in ipairs(languages) do
    local d = addon.localeData[lang]
    local n=0
    for key,entry in pairs(d.texts) do
        n=n+1
        assert(addon.localeData.deDE.texts[key],key)
        pool(entry.gruppe,4,false)
        if entry.ziel then pool(entry.ziel,1,true) end
        for _,s in ipairs(entry.gruppe) do assert(s~=generic[lang],key) end
        -- The older VoicesExpansion also appends two CAT/BEAR/TRAVEL lines.
        -- Those three retain old speech; all newly added form voices are emotes.
        if formSet[key] then
            local offset=(key=="CAT" or key=="BEAR" or key=="TRAVEL") and 2 or 0
            assert(isEmote(entry.gruppe[#entry.gruppe-offset]),key)
            assert(isEmote(entry.gruppe[#entry.gruppe-offset-1]),key)
        end
    end
    assert(n==65)
    for _,race in ipairs(races) do
        for _,key in ipairs({"BEAR","CAT"}) do
            local lines=d.racial[race][key].gruppe
            pool(lines,2,false)
            for _,s in ipairs(lines) do assert(isEmote(s),race.."/"..key) end
        end
        pool(d.ambientRacial[race].DREAM,2,false)
    end
    for _,race in ipairs({"SkyborneHighOrder","SkyborneWindshaper"}) do
        for _,key in ipairs({"MARK","REJUVENATION"}) do
            pool(d.racial[race][key].gruppe,2,false)
        end
    end
end
print("DruidenRP: 65 action families, five form voices and Skyborne fallback pools")
