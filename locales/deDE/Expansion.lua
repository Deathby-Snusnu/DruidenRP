-- SPDX-License-Identifier: CC-BY-SA-4.0
-- Copyright (c) 2026 Hannes Weichselbaum
-- Original ability-specific role-play; no recursive filler or client actions.
local _, addon = ...
local root = addon.localeData.deDE
local voices = {
    MARK = {"Ein Stück Wald für den Weg, selbst wenn kein Baum in Sicht ist.", "*zeichnet ein Blatt aus Licht über den offenen Händen.*"},
    GIFT = {"Viele Wurzeln halten den Boden besser als eine allein.", "*lässt einen Kranz aus grünen Funken durch die versammelten Reihen ziehen.*"},
    THORNS = {"Auch die friedlichste Rose behält ihre Dornen.", "*zeichnet mit zwei Fingern einen Kranz aus feinen Dornenschatten.*"},
    REJUVENATION = {"Die Heilung darf bleiben, wenn meine Hände längst ruhen.", "*lässt einen winzigen grünen Trieb in einem warmen Lichtschein erwachen.*"},
    REGROWTH = {"Was der Sturm zerbrach, muss nicht verloren bleiben.", "*führt die Hände zusammen, während sich feine grüne Lichtfasern verflechten.*"},
    HEALING_TOUCH = {"Die Erde kennt das Gewicht der Erschöpfung.", "*hält die Hand ruhig in einem langsam heller werdenden grünen Schimmer.*"},
    TRANQUILITY = {"Für einen Augenblick soll der Kampf seinen Atem anhalten.", "*senkt die Schultern, während ein leiser grüner Lichtregen niedergeht.*"},
    INNERVATE = {"Tief unter trockener Erde kann noch eine Quelle fließen.", "*führt einen aufsteigenden Strom blassgrünen Lichts durch die Finger.*"},
    REBIRTH = {"Der Kreis des Lebens öffnet sich noch einmal. Findet den Weg zurück.", "*legt einen Samen auf den Boden und hebt das Gesicht in einem stillen Ruf.*"},
    NATURES_GRASP = {"Meine Ruhe endet dort, wo die Wurzeln beginnen.", "*steht reglos, während feine Wurzelschatten unter den Füßen kriechen.*"},
    ROOTS = {"Der Weg braucht heute eine Pause.", "*presst die Handfläche zur Erde und verfolgt die aufschießenden Ranken.*"},
    MOONFIRE = {"Der Mond kann mehr als den Weg beleuchten.", "*fängt einen silbernen Funken ein und lässt ihn in kalter Flamme aufglühen.*"},
    WRATH = {"Auch ein stiller Hain kennt den Zorn des Gewitters.", "*schickt einen smaragdgrünen Lichtstoß aus der geöffneten Hand.*"},
    BARKSKIN = {"Die ältesten Bäume tragen ihre Narben wie einen Mantel.", "*betrachtet die Rindenstruktur, die sich über die Unterarme zieht.*"},
    BEAR = {"*atmet tief ein, während der Schwerpunkt sinkt und die Gestalt massiger wird.*", "*setzt die schweren Vorderpranken breit auf den Boden und schnaubt.*"},
    CAT = {"*schüttelt die letzten Spuren der aufrechten Gestalt aus dem Fell.*", "*senkt die Schnauze, spitzt die Ohren und prüft den Wind.*"},
    TRAVEL = {"*streckt die langen Läufe und setzt zu einem federnden Schritt an.*", "*schüttelt sich und richtet den Blick auf den offenen Weg.*"},
    AQUATIC = {"*gleitet durch die Wasseroberfläche und taucht in einer Spur kleiner Blasen ab.*", "*wendet sich geschmeidig in der Strömung und prüft die Tiefe.*"},
    MOONKIN = {"*schüttelt das Gefieder, bis sich darin ein silberner Schimmer verfängt.*", "*neigt den gefiederten Kopf zum Himmel und hebt die Arme.*"},
    TREE = {"*lässt die Zweige in einem ruhigen Bogen zur Seite wachsen.*", "*wiegt die Krone leicht und lässt warmes Grün zwischen den Blättern aufleuchten.*"},
    FLIGHT = {"*breitet das Gefieder aus und fängt einen aufsteigenden Luftstrom ein.*", "*kreist kurz über dem Boden, bevor die Flügel kräftig ausschlagen.*"},
    STARFIRE = {"Ein Stern hat lange auf diesen Augenblick gewartet.", "*zieht eine helle Sternenbahn mit den Fingerspitzen nach.*"},
    INSECT_SWARM = {"Ein einzelner Flügel ist leise. Tausend sind eine Warnung.", "*öffnet die Hände, während ein feines Summen anschwillt.*"},
    HURRICANE = {"Heute bleibt kein Blatt an seinem gewohnten Platz.", "*zieht beide Arme auseinander, bis sich die Luft in einem breiten Wirbel dreht.*"},
    FAERIE_FIRE = {"Das Verborgene bekommt eine neue Farbe.", "*schnippt einen violetten Lichtfunken aus der Hand.*"},
    FAERIE_FIRE_FERAL = {"*schüttelt violetten Lichtstaub aus dem Fell.*", "*richtet die Ohren auf, als sich ein Schimmer von der Pranke löst.*"},
    ECLIPSE = {"Licht und Schatten wechseln die Führung, nicht den Himmel.", "*schiebt zwei leuchtende Scheiben langsam übereinander.*"},
    WILD_GROWTH = {"Der Frühling kennt keine Warteschlange.", "*öffnet die Handflächen und lässt mehrere grüne Ranken aus Licht auseinanderwachsen.*"},
    BLOOM = {"Heute darf eine Knospe vor der Zeit aufgehen.", "*lässt die Finger auseinanderweichen wie sich öffnende Blütenblätter.*"},
    PRIMAL_BITE = {"*legt die Ohren an und entblößt kurz die Fangzähne.*", "*schnappt aus geduckter Haltung zu und zieht den Kopf zurück.*"},
    LACERATE = {"*hebt eine Pranke und lässt ein tiefes Grollen hören.*", "*setzt einen schweren Krallenhieb und zieht die Pranke wieder an den Körper.*"},
    REVIVE = {"Ein neuer Morgen wartet auch auf jene, die ihn nicht mehr sehen konnten.", "*kniet ruhig nieder und lässt ein zartes Licht über den Boden wandern.*"},
    SWIFTMEND = {"Die Zeit drängt. Die Hoffnung muss nicht warten.", "*bündelt einen grünen Lichtfunken in einer schnellen Handbewegung.*"},
    NATURES_SWIFTNESS = {"Auch Geduld kennt den richtigen Augenblick zur Eile.", "*sammelt einen Lichtfunken, noch bevor die Hand zur Ruhe kommt.*"},
    OMEN_OF_CLARITY = {"Die Antwort war schon da, bevor ich die Frage fand.", "*verharrt kurz, als hätte ein ferner Laut plötzlich Bedeutung gewonnen.*"},
    SOOTHE_ANIMAL = {"Ich bin hier, um zuzuhören, nicht um zu herrschen.", "*senkt den Blick, hält die Hände sichtbar und wartet ruhig.*"},
    HIBERNATE = {"Der Winter schenkt auch unruhigen Herzen einen stillen Ort.", "*führt die Hand langsam abwärts, während ein blasser Schimmer verblasst.*"},
    REMOVE_CURSE = {"Fremde Schatten sollen hier keine Wurzeln schlagen.", "*löst mit einer Drehung der Finger einen dunklen Lichtknoten.*"},
    CURE_POISON = {"Das Leben soll wieder klar und ungehindert fließen.", "*lässt einen trüben Lichtfaden in einem hellen Schimmer vergehen.*"},
    ABOLISH_POISON = {"Kein neuer Schatten soll den eben gereinigten Strom trüben.", "*zeichnet einen anhaltenden grünen Lichtkreis mit ruhiger Hand.*"},
    POUNCE = {"*spannt die Hinterläufe und zuckt mit der Schwanzspitze.*", "*springt aus dem Schatten und landet tief auf den Pfoten.*"},
    SHRED = {"*gleitet seitlich heran und hebt die ausgefahrenen Krallen.*", "*zieht nach dem Krallenhieb die Pfote eng an die Brust zurück.*"},
    RAKE = {"*fährt mit einer Vorderpfote in einem kurzen Bogen vor.*", "*setzt die Pfote wieder auf und verfolgt die Bewegung mit den Augen.*"},
    RIP = {"*duckt den Körper und zieht die Krallen in einer entschlossenen Bewegung zurück.*", "*springt mit einem kurzen Fauchen aus der unmittelbaren Reichweite.*"},
    FEROCIOUS_BITE = {"*spannt den Kiefer und legt das Gewicht nach vorn.*", "*schlägt mit dem Schwanz, schnappt kurz zu und weicht zurück.*"},
    CLAW = {"*spreizt die Zehen der Vorderpfote und zeigt die Krallen.*", "*setzt einen flinken Krallenstoß und richtet die Ohren neu aus.*"},
    MAUL = {"*richtet den schweren Bärenkörper auf und holt mit der Pranke aus.*", "*lässt die Pranke schwer niederfahren und setzt sie brummend wieder auf.*"},
    SWIPE = {"*dreht die mächtigen Schultern in einen breiten Prankenbogen.*", "*verlagert das Gewicht von einer Pranke auf die andere und fegt seitwärts.*"},
    BASH = {"*senkt den massigen Kopf und hebt kurz die Vorderpranke.*", "*setzt einen wuchtigen Hieb und bleibt fest auf den Pranken stehen.*"},
    GROWL = {"*stellt das Nackenfell auf und lässt ein tiefes Knurren hören.*", "*tritt mit vorgestreckter Schnauze vor die Gefährten und zeigt die Zähne.*"},
    ENRAGE = {"*scharrt mit den Pranken und schüttelt den mächtigen Kopf.*", "*atmet stoßweise aus, während das Fell sich sträubt.*"},
    DASH = {"*streckt sich flach über den Boden und beschleunigt.*", "*jagt mit langen federnden Sätzen davon, den Blick auf den Weg gerichtet.*"},
    PROWL = {"*hält eine Pfote kurz in der Luft, bis ein Geräusch verhallt.*", "*gleitet mit gesenktem Bauch lautlos am Rand der Deckung entlang.*"},
    FRENZIED_REGENERATION = {"*atmet in tiefen Stößen und schüttelt die erschöpften Glieder.*", "*stemmt die Vorderpranken in die Erde, bis ein grüner Schimmer das Fell durchzieht.*"},
    CHALLENGING_ROAR = {"*hebt den Kopf zu einem lang anhaltenden, dröhnenden Brüllen.*", "*stellt sich breit vor die Gruppe und lässt die Erde unter den Pranken beben.*"},
    FERAL_CHARGE = {"*senkt die massige Schulter und stößt sich mit den Hinterpranken ab.*", "*stürmt mit schweren Sätzen vorwärts, die Schnauze dicht über dem Boden.*"},
    DEMORALIZING_ROAR = {"*lässt ein raues Grollen anschwellen, bis die Luft zu vibrieren scheint.*", "*schüttelt die Mähne und brüllt mit weit geöffnetem Maul.*"},
    SHAPE_SHIFT = {"*hält inne, während sich die Silhouette im grünen Licht verändert.*", "*richtet die neue Gestalt aus und prüft vorsichtig das veränderte Gleichgewicht.*"},
    REJUVENATING_BLOOM = {"Ein Blatt entfaltet sich. Ein weiterer Atemzug beginnt.", "*lässt kleine Blüten aus einem langsam pulsierenden Licht wachsen.*"},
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
