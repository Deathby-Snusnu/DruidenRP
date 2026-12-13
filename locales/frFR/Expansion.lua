-- SPDX-License-Identifier: CC-BY-SA-4.0
-- Copyright (c) 2026 Hannes Weichselbaum
-- Original ability-specific role-play; no recursive filler or client actions.
local _, addon = ...
local root = addon.localeData.frFR
local voices = {
    MARK = {"Un peu de forêt pour la route, même lorsqu'aucun arbre n'est en vue.", "*dessine une feuille de lumière au-dessus de ses paumes.*"},
    GIFT = {"Plusieurs racines retiennent mieux la terre qu'une seule.", "*laisse une couronne d'étincelles vertes parcourir les rangs.*"},
    THORNS = {"Même la rose la plus paisible conserve ses épines.", "*dessine de deux doigts une couronne d'ombres épineuses.*"},
    REJUVENATION = {"Que la guérison demeure bien après le repos de mes mains.", "*laisse une petite pousse verte s'éveiller dans une lueur chaude.*"},
    REGROWTH = {"Ce que la tempête a brisé n'est pas forcément perdu.", "*rapproche les mains tandis que de fins fils verts s'entrelacent.*"},
    HEALING_TOUCH = {"La terre connaît le poids de l'épuisement.", "*garde la main immobile dans une lueur verte qui s'intensifie.*"},
    TRANQUILITY = {"Que le combat retienne son souffle un instant.", "*abaisse les épaules tandis qu'une douce pluie lumineuse verte descend.*"},
    INNERVATE = {"Une source peut encore couler sous la terre sèche.", "*guide un courant de lumière vert pâle entre ses doigts.*"},
    REBIRTH = {"Le cercle de la vie s'ouvre encore. Retrouvez le chemin du retour.", "*pose une graine au sol et lève le visage dans un appel silencieux.*"},
    NATURES_GRASP = {"Mon calme prend fin là où commencent les racines.", "*reste immobile tandis que de fines ombres de racines rampent sous ses pieds.*"},
    ROOTS = {"Le chemin a besoin d'une pause aujourd'hui.", "*dirige la paume vers la terre et suit les lianes qui jaillissent.*"},
    MOONFIRE = {"La lune peut faire davantage qu'éclairer le chemin.", "*cueille une étincelle argentée et la laisse s'embraser en flamme froide.*"},
    WRATH = {"Même un bosquet paisible connaît la colère de l'orage.", "*projette une impulsion émeraude de sa paume ouverte.*"},
    BARKSKIN = {"Les arbres les plus anciens portent leurs cicatrices comme un manteau.", "*observe les motifs d'écorce qui gagnent ses avant-bras.*"},
    BEAR = {"*respire profondément tandis que le centre de gravité s'abaisse et la silhouette s'alourdit.*", "*pose largement ses lourdes pattes avant et renifle.*"},
    CAT = {"*secoue les dernières traces de la posture debout hors de son pelage.*", "*abaisse le museau, dresse les oreilles et hume le vent.*"},
    TRAVEL = {"*étire ses longues pattes et adopte une foulée souple.*", "*se secoue et fixe le chemin dégagé.*"},
    AQUATIC = {"*glisse sous la surface et plonge dans un sillage de petites bulles.*", "*vire avec souplesse dans le courant et observe les profondeurs.*"},
    MOONKIN = {"*ébouriffe son plumage jusqu'à y retenir un éclat argenté.*", "*incline la tête emplumée vers le ciel et lève les bras.*"},
    TREE = {"*laisse les branches croître en un arc paisible.*", "*balance doucement sa cime tandis qu'une lueur verte brille entre les feuilles.*"},
    FLIGHT = {"*déploie son plumage et saisit un courant ascendant.*", "*décrit un bref cercle au-dessus du sol avant de battre puissamment des ailes.*"},
    STARFIRE = {"Une étoile attend cet instant depuis longtemps.", "*suit du bout des doigts une brillante trajectoire stellaire.*"},
    INSECT_SWARM = {"Une aile est silencieuse. Mille sont un avertissement.", "*ouvre les mains tandis qu'un léger bourdonnement s'amplifie.*"},
    HURRICANE = {"Aujourd'hui, aucune feuille ne reste à sa place habituelle.", "*écarte les bras jusqu'à ce que l'air forme un vaste tourbillon.*"},
    FAERIE_FIRE = {"Ce qui se cache prend une nouvelle couleur.", "*lance une étincelle violette du bout des doigts.*"},
    FAERIE_FIRE_FERAL = {"*secoue une poussière lumineuse violette hors de son pelage.*", "*dresse les oreilles tandis qu'une lueur se détache de sa patte.*"},
    ECLIPSE = {"Lumière et ombre échangent leur rôle, pas le ciel.", "*fait lentement glisser deux disques lumineux l'un sur l'autre.*"},
    WILD_GROWTH = {"Le printemps ne connaît pas les files d'attente.", "*ouvre les paumes et laisse plusieurs vrilles de lumière verte se ramifier.*"},
    BLOOM = {"Aujourd'hui, un bourgeon peut s'ouvrir avant l'heure.", "*écarte les doigts tels des pétales qui s'ouvrent.*"},
    PRIMAL_BITE = {"*couche les oreilles et découvre brièvement ses crocs.*", "*happe en position accroupie puis ramène la tête.*"},
    LACERATE = {"*lève une patte et laisse entendre un grondement sourd.*", "*porte un lourd coup de griffes et ramène la patte contre le corps.*"},
    REVIVE = {"Une nouvelle aube attend aussi ceux qui ne pouvaient plus la voir.", "*s'agenouille en silence et laisse une douce lumière parcourir le sol.*"},
    SWIFTMEND = {"Le temps presse. L'espoir n'a pas à attendre.", "*concentre une étincelle verte d'un geste rapide.*"},
    NATURES_SWIFTNESS = {"Même la patience connaît le bon moment pour se hâter.", "*recueille une étincelle avant même que la main s'immobilise.*"},
    OMEN_OF_CLARITY = {"La réponse était déjà là avant que je trouve la question.", "*s'immobilise comme si un son lointain venait de prendre un sens.*"},
    SOOTHE_ANIMAL = {"Je suis ici pour écouter, pas pour dominer.", "*baisse les yeux, garde les mains visibles et attend calmement.*"},
    HIBERNATE = {"L'hiver offre même aux cœurs agités un lieu paisible.", "*abaisse lentement la main tandis qu'une lueur pâle s'efface.*"},
    REMOVE_CURSE = {"Que les ombres étrangères ne prennent pas racine ici.", "*défait un nœud de lumière sombre d'un mouvement des doigts.*"},
    CURE_POISON = {"Que la vie coule de nouveau, limpide et sans entrave.", "*laisse un fil lumineux trouble se dissoudre dans un éclat clair.*"},
    ABOLISH_POISON = {"Qu'aucune nouvelle ombre ne trouble le courant qui vient d'être purifié.", "*trace un cercle vert persistant d'une main calme.*"},
    POUNCE = {"*tend les pattes arrière et agite le bout de la queue.*", "*bondit hors de l'ombre et atterrit bas sur ses pattes.*"},
    SHRED = {"*se glisse de côté et lève les griffes sorties.*", "*ramène la patte contre la poitrine après le coup de griffes.*"},
    RAKE = {"*projette une patte avant en un arc bref.*", "*repose la patte et suit le mouvement du regard.*"},
    RIP = {"*abaisse le corps et ramène les griffes d'un mouvement résolu.*", "*bondit hors de portée immédiate avec un bref feulement.*"},
    FEROCIOUS_BITE = {"*contracte la mâchoire et déplace son poids vers l'avant.*", "*fouette de la queue, happe brièvement et recule.*"},
    CLAW = {"*écarte les doigts de la patte avant et découvre les griffes.*", "*porte un vif coup de griffes et réoriente les oreilles.*"},
    MAUL = {"*redresse son lourd corps d'ours et arme une patte.*", "*abat lourdement la patte puis la repose en grondant.*"},
    SWIPE = {"*fait pivoter ses puissantes épaules dans un large balayage de patte.*", "*transfère son poids d'une patte à l'autre et balaie de côté.*"},
    BASH = {"*abaisse sa tête massive et lève brièvement une patte avant.*", "*porte un coup puissant et reste fermement campé sur ses pattes.*"},
    GROWL = {"*hérisse les poils de la nuque et laisse entendre un grondement profond.*", "*s'avance devant les compagnons, museau en avant et dents découvertes.*"},
    ENRAGE = {"*gratte le sol de ses pattes et secoue sa tête massive.*", "*expire par à-coups tandis que le pelage se hérisse.*"},
    DASH = {"*s'allonge près du sol et accélère.*", "*s'élance à grandes foulées souples, le regard fixé sur le chemin.*"},
    PROWL = {"*garde une patte en l'air jusqu'à ce qu'un bruit s'éteigne.*", "*glisse sans bruit au bord du couvert, ventre abaissé.*"},
    FRENZIED_REGENERATION = {"*respire par profondes saccades et secoue ses membres fatigués.*", "*ancre les pattes avant dans la terre jusqu'à ce qu'une lueur verte traverse le pelage.*"},
    CHALLENGING_ROAR = {"*lève la tête dans un long rugissement retentissant.*", "*se place largement devant le groupe et fait trembler la terre sous ses pattes.*"},
    FERAL_CHARGE = {"*abaisse son épaule massive et prend appui sur ses pattes arrière.*", "*charge à grands bonds lourds, le museau près du sol.*"},
    DEMORALIZING_ROAR = {"*laisse enfler un grondement rauque jusqu'à faire vibrer l'air.*", "*secoue sa crinière et rugit la gueule grande ouverte.*"},
    SHAPE_SHIFT = {"*s'immobilise tandis que sa silhouette change dans une lumière verte.*", "*ajuste sa nouvelle forme et éprouve prudemment son nouvel équilibre.*"},
    REJUVENATING_BLOOM = {"Une feuille se déploie. Un nouveau souffle commence.", "*laisse de petites fleurs croître dans une lumière qui pulse lentement.*"},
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
    NightElf = { BEAR = {"*pose ses lourdes pattes entre les racines et écoute le bosquet nocturne.*", "*hérisse son épais pelage tandis que le clair de lune parcourt son dos.*"}, CAT = {"*glisse à pas feutrés dans une bande de clair de lune.*", "*tourne les oreilles vers le bruissement des arbres anciens.*"} },
    Tauren = { BEAR = {"*ancre ses lourdes pattes dans la terre et renifle face au vent.*", "*abaisse sa large tête comme pour écouter le cœur des plaines.*"}, CAT = {"*se tapit dans les hautes herbes et regarde vers l'horizon.*", "*hume le vent, museau levé, avant de reprendre sa route.*"} },
    Skyborne = { BEAR = {"*ancre ses pattes au sol et lève le museau vers la brise.*", "*secoue son pelage tandis qu'une rafale effleure ses larges épaules.*"}, CAT = {"*glisse à pas souples sur le sol balayé par le vent.*", "*immobilise sa queue et suit du regard un nuage qui passe.*"} },
    SkyborneHighOrder = { BEAR = {"*pose les pattes avant en mouvements remarquablement réguliers.*", "*ajuste sa lourde silhouette dans une posture calme et équilibrée.*"}, CAT = {"*pose chaque patte devant l'autre avec une précision presque cérémonielle.*", "*ramène la queue contre le corps en un arc maîtrisé.*"} },
    SkyborneWindshaper = { BEAR = {"*se secoue vigoureusement et laisse la brise ébouriffer son épais pelage.*", "*tourne sa silhouette massive vers le vent avec une surprenante légèreté.*"}, CAT = {"*bondit avec entrain par-dessus une pierre et atterrit presque sans bruit.*", "*agite les oreilles comme pour suivre une rafale imprévisible.*"} },
}
for race, entries in pairs(forms) do
    local profile = assert(root.racial[race],race)
    for key, lines in pairs(entries) do
        profile[key] = profile[key] or {gruppe={}}
        append(profile[key].gruppe, lines)
    end
end
-- The old recursive expansion populated these empty pools accidentally.
append(root.racial.SkyborneHighOrder.MARK.gruppe, {"Que l'équilibre guide nos pas.", "*trace un signe de feuille symétrique au-dessus de ses mains.*"})
append(root.racial.SkyborneHighOrder.REJUVENATION.gruppe, {"La guérison trouve son propre rythme. Je l'aide à se déployer.", "*dispose trois pétales lumineux en un cercle paisible.*"})
append(root.racial.SkyborneWindshaper.MARK.gruppe, {"Où que le vent nous mène, que la nature nous accompagne.", "*laisse quelques feuilles lumineuses tourbillonner autour de sa silhouette.*"})
append(root.racial.SkyborneWindshaper.REJUVENATION.gruppe, {"Un nouveau souffle est une petite part de liberté.", "*cueille un tourbillon d'air chaud entre ses paumes.*"})
local reflections = {
    NightElf = {"Le Rêve se souvient du parfum d'une forêt quittée depuis longtemps.", "*s'attarde sous les étoiles et observe un point lumineux lointain.*"},
    Tauren = {"La Terre-Mère porte aussi ceux qui doivent encore trouver leur chemin.", "*replace une pierre plate dans l'herbe et marque une pause reconnaissante.*"},
    Skyborne = {"Certains chemins commencent au premier souffle après un long vol.", "*tend une main dans le courant d'air et observe les feuilles bouger.*"},
    SkyborneHighOrder = {"Même dans les rêves, on peut trouver des liens sans les enfermer dans des règles.", "*dispose trois feuilles en étoile et observe les espaces qui les séparent.*"},
    SkyborneWindshaper = {"Un rêve n'a besoin d'aucun plan de vol fixe.", "*laisse une feuille s'envoler de sa paume ouverte.*"},
}
for race, lines in pairs(reflections) do
    root.ambientRacial[race] = root.ambientRacial[race] or {}
    local category = "DREAM"
    root.ambientRacial[race][category] = root.ambientRacial[race][category] or {}
    append(root.ambientRacial[race][category], lines)
end
