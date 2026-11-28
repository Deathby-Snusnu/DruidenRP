-- SPDX-License-Identifier: CC-BY-SA-4.0
-- Additive, original RP dialogue; no event handlers or protected actions.
local _, addon = ...
local root = addon.localeData.deDE
local function append(pool, additions)
    if type(pool) ~= "table" then return end
    for _, line in ipairs(additions) do
        local duplicate = false
        for _, previous in ipairs(pool) do if previous == line then duplicate = true; break end end
        if not duplicate then pool[#pool + 1] = line end
    end
end
append(root.texts.BEAR.gruppe, { "Ich werde zum Fels, damit andere weitergehen können.", "*senkt den Kopf, während Fell und mächtige Tatzen die Gestalt übernehmen.*" })
append(root.texts.CAT.gruppe, { "Lautlos ist kein Trick. Es ist Geduld auf vier Pfoten.", "*duckt sich geschmeidig, während die Silhouette katzenhaft wird.*" })
append(root.texts.TRAVEL.gruppe, { "Der Weg beginnt unter meinen Füßen, nicht auf der Karte.", "*streckt sich, bis die Glieder die schnelle Reisegestalt annehmen.*" })
append(root.texts.REJUVENATION.gruppe, { "Ein neuer Trieb braucht Zeit. Auch Heilung folgt diesem Gesetz.", "*zeichnet mit der Hand einen Kreis, aus dem sanftes Grün aufsteigt.*" })
append(root.texts.REJUVENATION.ziel, { "Ein neuer Trieb braucht Zeit. Auch Heilung folgt diesem Gesetz.", "*zeichnet mit der Hand einen Kreis, aus dem sanftes Grün aufsteigt.*" })
append(root.texts.MOONFIRE.gruppe, { "Elunes Schimmer fällt selbst auf die dunkelsten Wege.", "*hebt die Hand, als würde ein Splitter Mondlicht darin ruhen.*" })
append(root.texts.MOONFIRE.ziel, { "Elunes Schimmer fällt selbst auf die dunkelsten Wege.", "*hebt die Hand, als würde ein Splitter Mondlicht darin ruhen.*" })
append(root.ambient.NATURE, { "Kein Blatt wächst schneller, nur weil ich ungeduldig bin.", "*betrachtet eine junge Knospe und lässt sie ungestört.*" })
append(root.ambient.SHAPESHIFT, { "Vier Pfoten erinnern die Welt anders als zwei Füße.", "*lockert die Schultern, als lausche der Körper einer anderen Gestalt.*" })
append(root.ambient.DREAM, { "Im Traum sind selbst alte Wurzeln noch unterwegs.", "*schließt die Augen und lauscht einem fernen Waldrauschen.*" })
