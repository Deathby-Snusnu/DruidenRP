-- SPDX-License-Identifier: CC-BY-SA-4.0
-- Copyright (c) 2026 Hannes Weichselbaum
-- Original ability-specific role-play; no recursive filler or client actions.
local _, addon = ...
local root = addon.localeData.enUS
local voices = {
    MARK = {"A piece of forest for the road, even when no tree is in sight.", "*traces a leaf of light above the open palms.*"},
    GIFT = {"Many roots hold the soil better than one alone.", "*lets a wreath of green sparks pass through the gathered ranks.*"},
    THORNS = {"Even the most peaceful rose keeps its thorns.", "*traces a wreath of slender thorn shadows with two fingers.*"},
    REJUVENATION = {"Let healing linger long after my hands are at rest.", "*lets a tiny green shoot awaken in a warm glow.*"},
    REGROWTH = {"What the storm broke need not remain lost.", "*brings both hands together as fine green threads of light intertwine.*"},
    HEALING_TOUCH = {"The earth knows the weight of exhaustion.", "*holds a hand steady in a slowly brightening green glow.*"},
    TRANQUILITY = {"For a moment, let the battle hold its breath.", "*lowers the shoulders as a gentle green rain of light descends.*"},
    INNERVATE = {"A spring may still run beneath dry earth.", "*guides a rising stream of pale green light through the fingers.*"},
    REBIRTH = {"The circle of life opens once more. Find the way back.", "*places a seed on the ground and raises the face in a silent appeal.*"},
    NATURES_GRASP = {"My calm ends where the roots begin.", "*stands motionless as slender root shadows creep beneath the feet.*"},
    ROOTS = {"The road needs a pause today.", "*presses a palm toward the earth and follows the rising vines.*"},
    MOONFIRE = {"The moon can do more than light the road.", "*catches a silver spark and lets it flare into cold flame.*"},
    WRATH = {"Even a quiet grove knows the wrath of a thunderstorm.", "*sends an emerald pulse of light from the open palm.*"},
    BARKSKIN = {"The oldest trees wear their scars like a cloak.", "*studies the bark pattern spreading over the forearms.*"},
    BEAR = {"*breathes deeply as the center of gravity lowers and the body grows massive.*", "*plants the heavy forepaws wide on the ground and snorts.*"},
    CAT = {"*shakes the last traces of the upright form from the fur.*", "*lowers the muzzle, pricks the ears and tests the wind.*"},
    TRAVEL = {"*stretches the long legs and settles into a springing stride.*", "*shakes the body and fixes the gaze on the open road.*"},
    AQUATIC = {"*slips through the surface and dives in a trail of small bubbles.*", "*turns gracefully in the current and surveys the depths.*"},
    MOONKIN = {"*ruffles the feathers until a silver shimmer catches in them.*", "*tilts the feathered head toward the sky and raises both arms.*"},
    TREE = {"*lets the branches grow outward in a gentle arc.*", "*sways the crown gently as warm green light shines between the leaves.*"},
    FLIGHT = {"*spreads the feathers and catches a rising current of air.*", "*circles briefly above the ground before beating the wings powerfully.*"},
    STARFIRE = {"A star has waited a long time for this moment.", "*traces a bright stellar path with the fingertips.*"},
    INSECT_SWARM = {"One wing is quiet. A thousand are a warning.", "*opens both hands as a delicate buzz grows louder.*"},
    HURRICANE = {"Today no leaf stays in its accustomed place.", "*draws both arms apart until the air turns in a broad vortex.*"},
    FAERIE_FIRE = {"What is hidden gains a new color.", "*flicks a violet spark of light from the hand.*"},
    FAERIE_FIRE_FERAL = {"*shakes violet dust of light from the fur.*", "*pricks the ears as a shimmer leaves the paw.*"},
    ECLIPSE = {"Light and shadow trade the lead, not the sky.", "*slowly slides two luminous discs across one another.*"},
    WILD_GROWTH = {"Spring knows no waiting line.", "*opens both palms and lets several green tendrils of light branch apart.*"},
    BLOOM = {"Today a bud may open ahead of its time.", "*lets the fingers spread like opening petals.*"},
    PRIMAL_BITE = {"*flattens the ears and briefly bares the fangs.*", "*snaps from a crouch and draws the head back.*"},
    LACERATE = {"*raises a paw and lets out a deep rumble.*", "*delivers a heavy claw strike and draws the paw back to the body.*"},
    REVIVE = {"A new dawn awaits those who could no longer see it.", "*kneels quietly and lets a delicate light travel across the ground.*"},
    SWIFTMEND = {"Time presses. Hope need not wait.", "*gathers a green spark of light in a quick hand motion.*"},
    NATURES_SWIFTNESS = {"Even patience knows the right moment for haste.", "*gathers a spark before the hand comes to rest.*"},
    OMEN_OF_CLARITY = {"The answer was there before I found the question.", "*pauses as though a distant sound had suddenly gained meaning.*"},
    SOOTHE_ANIMAL = {"I am here to listen, not to rule.", "*lowers the gaze, keeps both hands visible and waits calmly.*"},
    HIBERNATE = {"Winter grants even restless hearts a quiet place.", "*moves a hand slowly downward as a pale shimmer fades.*"},
    REMOVE_CURSE = {"Foreign shadows shall take no root here.", "*loosens a knot of dark light with a turn of the fingers.*"},
    CURE_POISON = {"Let life flow clear and unhindered once more.", "*lets a murky thread of light dissolve in a bright shimmer.*"},
    ABOLISH_POISON = {"Let no new shadow cloud the freshly cleared stream.", "*traces a lingering circle of green light with a steady hand.*"},
    POUNCE = {"*tenses the hind legs and flicks the tail tip.*", "*leaps from shadow and lands low on the paws.*"},
    SHRED = {"*glides in from the side and raises the extended claws.*", "*draws the paw close to the chest after the claw strike.*"},
    RAKE = {"*lashes forward with a forepaw in a short arc.*", "*plants the paw again and follows the motion with the eyes.*"},
    RIP = {"*lowers the body and draws the claws back in a decisive motion.*", "*leaps out of immediate reach with a short hiss.*"},
    FEROCIOUS_BITE = {"*tenses the jaw and shifts weight forward.*", "*lashes the tail, snaps briefly and retreats.*"},
    CLAW = {"*spreads the toes of the forepaw and exposes the claws.*", "*delivers a quick claw strike and swivels the ears.*"},
    MAUL = {"*rears the heavy bear body and draws back a paw.*", "*brings the paw down heavily and plants it again with a rumble.*"},
    SWIPE = {"*turns the massive shoulders into a broad sweep of the paw.*", "*shifts weight from one paw to the other and sweeps sideways.*"},
    BASH = {"*lowers the massive head and briefly lifts a forepaw.*", "*delivers a forceful blow and stands firmly on the paws.*"},
    GROWL = {"*raises the neck fur and lets out a deep growl.*", "*steps before the companions, muzzle forward and teeth bared.*"},
    ENRAGE = {"*scrapes the ground with the paws and shakes the massive head.*", "*exhales in bursts as the fur bristles.*"},
    DASH = {"*stretches low over the ground and accelerates.*", "*races away in long springing bounds, eyes fixed on the path.*"},
    PROWL = {"*holds one paw briefly in the air until a sound fades.*", "*glides silently along the edge of cover with belly lowered.*"},
    FRENZIED_REGENERATION = {"*breathes in deep bursts and shakes the weary limbs.*", "*braces the forepaws against the earth until a green shimmer runs through the fur.*"},
    CHALLENGING_ROAR = {"*raises the head in a prolonged, booming roar.*", "*stands broad before the group and lets the earth tremble beneath the paws.*"},
    FERAL_CHARGE = {"*lowers the massive shoulder and pushes off with the hind paws.*", "*charges in heavy bounds, muzzle close to the ground.*"},
    DEMORALIZING_ROAR = {"*lets a rough rumble swell until the air seems to vibrate.*", "*shakes the mane and roars with jaws wide open.*"},
    SHAPE_SHIFT = {"*pauses as the silhouette changes within green light.*", "*settles into the new shape and carefully tests the altered balance.*"},
    REJUVENATING_BLOOM = {"A leaf unfolds. Another breath begins.", "*lets small flowers grow from a slowly pulsing light.*"},
}
local function append(pool, additions)
    for _, line in ipairs(additions) do
        local found = false
        for _, previous in ipairs(pool) do if previous == line then found = true; break end end
        if not found then pool[#pool+1] = line end
    end
end
for key, lines in pairs(voices) do
    local entry = assert(root.texts[key], key)
    append(assert(entry.gruppe, key.."/gruppe"), lines)
    -- Preserve existing target structure. No new target placeholders.
    if type(entry.ziel) == "table" then append(entry.ziel, lines) end
end

-- Distinct, target-free racial form voices and ambient reflections.
local forms = {
    NightElf = { BEAR = {"*settles massive paws among the roots and listens to the nocturnal grove.*", "*bristles the thick fur as moonlight crosses the back.*"}, CAT = {"*glides on silent paws through a strip of moonlight.*", "*turns the ears toward the rustling of ancient trees.*"} },
    Tauren = { BEAR = {"*plants heavy paws firmly on the earth and snorts into the wind.*", "*lowers the broad head as if listening to the heartbeat of the plains.*"}, CAT = {"*crouches low in the tall grass and looks toward the horizon.*", "*tests the wind with muzzle raised before the paws move onward.*"} },
    Skyborne = { BEAR = {"*braces the paws against the earth and lifts the muzzle into the breeze.*", "*shakes the fur as a gust brushes the broad shoulders.*"}, CAT = {"*glides in springing steps across the windswept ground.*", "*holds the tail still and follows a passing cloud with the eyes.*"} },
    SkyborneHighOrder = { BEAR = {"*sets the forepaws down with strikingly even movements.*", "*aligns the heavy form in a calm, balanced stance.*"}, CAT = {"*places each paw ahead of the next with almost ceremonial precision.*", "*draws the tail close to the body in a controlled arc.*"} },
    SkyborneWindshaper = { BEAR = {"*shakes vigorously and lets the breeze ruffle the thick fur.*", "*turns the massive form into the wind with surprising lightness.*"}, CAT = {"*bounds playfully over a stone and lands almost silently.*", "*flicks the ears as though following an unpredictable gust.*"} },
}
for race, entries in pairs(forms) do
    local profile = assert(root.racial[race],race)
    for key, lines in pairs(entries) do
        profile[key] = profile[key] or {gruppe={}}
        append(profile[key].gruppe, lines)
    end
end
-- The old recursive expansion populated these empty pools accidentally.
append(root.racial.SkyborneHighOrder.MARK.gruppe, {"May balance guide our steps.", "*traces a symmetrical leaf sigil above the hands.*"})
append(root.racial.SkyborneHighOrder.REJUVENATION.gruppe, {"Healing finds its own rhythm. I help it unfold.", "*arranges three luminous petals in a calm circle.*"})
append(root.racial.SkyborneWindshaper.MARK.gruppe, {"Wherever the wind takes us, may the wilds go with us.", "*lets a few luminous leaves swirl around the body.*"})
append(root.racial.SkyborneWindshaper.REJUVENATION.gruppe, {"A new breath is a small measure of freedom.", "*catches a warm swirl of air between the open palms.*"})
local reflections = {
    NightElf = {"The Dream remembers the scent of a forest we left long ago.", "*lingers beneath the stars and watches a distant point of light.*"},
    Tauren = {"The Earth Mother carries even those who have yet to find their way.", "*returns a flat stone to the grass and pauses in gratitude.*"},
    Skyborne = {"Some roads begin with the first breath after a long flight.", "*holds a hand in the current and watches the leaves move.*"},
    SkyborneHighOrder = {"Even in dreams we can find patterns without imprisoning them in rules.", "*arranges three leaves in a star pattern and studies the spaces between them.*"},
    SkyborneWindshaper = {"A dream needs no fixed flight plan.", "*lets a leaf rise from the open palm into the wind.*"},
}
for race, lines in pairs(reflections) do
    root.ambientRacial[race] = root.ambientRacial[race] or {}
    local category = "DREAM"
    root.ambientRacial[race][category] = root.ambientRacial[race][category] or {}
    append(root.ambientRacial[race][category], lines)
end
