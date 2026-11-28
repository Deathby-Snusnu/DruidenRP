-- SPDX-License-Identifier: CC-BY-SA-4.0
-- Additive, original RP dialogue; no event handlers or protected actions.
local _, addon = ...
local root = addon.localeData.enUS
local function append(pool, additions)
    if type(pool) ~= "table" then return end
    for _, line in ipairs(additions) do
        local duplicate = false
        for _, previous in ipairs(pool) do if previous == line then duplicate = true; break end end
        if not duplicate then pool[#pool + 1] = line end
    end
end
append(root.texts.BEAR.gruppe, { "I become the stone so others may keep walking.", "*lowers the head as fur and heavy paws take shape.*" })
append(root.texts.CAT.gruppe, { "Silence is no trick. It is patience on four paws.", "*crouches gracefully as the silhouette takes feline form.*" })
append(root.texts.TRAVEL.gruppe, { "The journey starts beneath my feet, not on the map.", "*stretches as limbs settle into a swift traveling shape.*" })
append(root.texts.REJUVENATION.gruppe, { "A new shoot needs time. Healing follows the same law.", "*draws a circle from which a gentle green glow rises.*" })
append(root.texts.REJUVENATION.ziel, { "A new shoot needs time. Healing follows the same law.", "*draws a circle from which a gentle green glow rises.*" })
append(root.texts.MOONFIRE.gruppe, { "Elune's glow reaches even the darkest paths.", "*raises a hand as though holding a fragment of moonlight.*" })
append(root.texts.MOONFIRE.ziel, { "Elune's glow reaches even the darkest paths.", "*raises a hand as though holding a fragment of moonlight.*" })
append(root.ambient.NATURE, { "No leaf grows faster because I am impatient.", "*studies a young bud and leaves it undisturbed.*" })
append(root.ambient.SHAPESHIFT, { "Four paws remember the world differently than two feet.", "*loosens the shoulders as if listening to another shape.*" })
append(root.ambient.DREAM, { "In dreams, even ancient roots are still traveling.", "*closes the eyes and listens to a distant forest murmur.*" })
