-- SPDX-License-Identifier: CC-BY-SA-4.0
-- Additive, original RP dialogue; no event handlers or protected actions.
local _, addon = ...
local root = addon.localeData.frFR
local function append(pool, additions)
    if type(pool) ~= "table" then return end
    for _, line in ipairs(additions) do
        local duplicate = false
        for _, previous in ipairs(pool) do if previous == line then duplicate = true; break end end
        if not duplicate then pool[#pool + 1] = line end
    end
end
append(root.texts.BEAR.gruppe, { "Je deviens le roc pour que les autres puissent avancer.", "*baisse la tête tandis que fourrure et puissantes pattes prennent forme.*" })
append(root.texts.CAT.gruppe, { "Le silence n'est pas une astuce, mais la patience sur quatre pattes.", "*s'accroupit avec grâce tandis que sa silhouette devient féline.*" })
append(root.texts.TRAVEL.gruppe, { "Le voyage commence sous mes pieds, pas sur la carte.", "*s'étire et prend la forme agile du voyage.*" })
append(root.texts.REJUVENATION.gruppe, { "Une jeune pousse a besoin de temps. La guérison aussi.", "*dessine un cercle d'où monte une douce lumière verte.*" })
append(root.texts.REJUVENATION.ziel, { "Une jeune pousse a besoin de temps. La guérison aussi.", "*dessine un cercle d'où monte une douce lumière verte.*" })
append(root.texts.MOONFIRE.gruppe, { "La lueur d'Élune atteint même les chemins les plus sombres.", "*lève la main comme si elle contenait un fragment de lune.*" })
append(root.texts.MOONFIRE.ziel, { "La lueur d'Élune atteint même les chemins les plus sombres.", "*lève la main comme si elle contenait un fragment de lune.*" })
append(root.ambient.NATURE, { "Aucune feuille ne pousse plus vite parce que je suis impatient.", "*observe un jeune bourgeon et le laisse tranquille.*" })
append(root.ambient.SHAPESHIFT, { "Quatre pattes gardent d'autres souvenirs du monde que deux pieds.", "*détend ses épaules comme pour écouter une autre forme.*" })
append(root.ambient.DREAM, { "Dans les rêves, même les vieilles racines voyagent encore.", "*ferme les yeux et écoute un lointain murmure de forêt.*" })
