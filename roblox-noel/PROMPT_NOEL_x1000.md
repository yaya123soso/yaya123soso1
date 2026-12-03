# 🎄 Événement de Noël Roblox (Luau) — analyse de la vidéo + prompt « version x1000 »

Source analysée : TikTok de @doll3333333, « mise à jour de noël sur #frenchclub » (41 s).
C'est la mise à jour de Noël du jeu social Roblox *French Club*, filmée en jeu sur PC, de nuit, sous la neige. Il n'y a pas de voix off, seulement une musique.

---

## Partie A — Tout ce qu'il y a dans la vidéo, seconde par seconde

| Temps | Ce qu'on voit | Système de jeu derrière |
|---|---|---|
| 0–3 s | Spawn de nuit, neige qui tombe. Grand sapin avec guirlandes multicolores et étoile dorée, petit sapin blanc lumineux, autres joueurs, une patinoire. Le joueur fait un emote « coucou ». Au-dessus de sa tête : le tag `CONTENT-CREATOR`, puis son pseudo en couleur et son @. Hotbar : `PR`, `Bunny`, `Bat` (OFF), `Throw`, `Witchbroom`. | Hub social, décor saisonnier, emotes, titres/tags au-dessus du pseudo, objets des events d'avant (Halloween) |
| 3–4 s | Carte « FRENCHCLUB » : vignette du jeu avec la map enneigée et la patinoire aux anneaux colorés. | (montage TikTok) |
| 4–9 s | Balade dans une forêt enneigée : feu de camp entouré de bancs en rondins, sucre d'orge géant, guirlandes suspendues aux arbres, bonhomme de neige au loin, sapins illuminés. | Map extérieure décorée, éclairage de nuit, particules de neige |
| 9–13 s | Ouverture du **SHOP** (« Gear, passes, titles and fonts ») : monnaie 281 avec bouton « + », onglets `Q Home / Time / Crédit E`, barre de recherche, filtre « Owned », catégories Gear / Cases / Passes / Fonts. Bandeau rouge **🎄 CHRISTMAS — Édition limitée · jusqu'à la fin de Noël** avec 4 objets NEW : **Christmas Case (500)**, **Sleigh (999)**, **Snow Launcher (799)**, **Snowman (599)**. En dessous : Bat, Bunny, Carry. Le haut de la fenêtre est couvert de neige avec une guirlande. | Boutique en monnaie virtuelle, objets limités dans le temps, catégories, recherche |
| 13–18 s | Nouvelle hotbar : `PR`, `Snow Launcher` (cooldown affiché sur le slot : 30, 29, 28…), `Christmas Case x5`, `Snowman` (interrupteur ON), `Sleigh`. Un **bonhomme de neige compagnon** suit le joueur. Le joueur monte dans un **traîneau volant** rouge et or et survole la map avec une traînée de flocons, le bonhomme de neige à côté de lui. | Outils, compagnon, véhicule volant, cooldowns |
| 18–27 s | Atterrissage dans une zone de forêt avec tables et chaises (boutons « 🔒 DÉVERROUILLER — Porte verrouillée » et « ⚙ RÉGLAGES — Gérer ta place » : c'est un système de place perso). Le joueur ouvre ses **Christmas Case** : un cadeau géant apparaît et explose dans un flash blanc. L'objet obtenu flotte au-dessus de sa tête, son nom et sa rareté s'affichent en haut à gauche et un **anneau lumineux de la couleur de la rareté** apparaît au sol : Candy Cane (COMMUN, blanc), Snow Globe (RARE, bleu), Hot Chocolate (PEU COMMUN, vert), Nutcracker (ÉPIQUE, violet, avec un gros nuage violet), Candy Cane. Le compteur passe de x5 à x4, x3, x2. Le bonhomme de neige éternue : « ATCHOUM ! ». | Lootbox avec raretés, effets d'ouverture, inventaire, réaction du compagnon |
| 27–33 s | Retour au hub, **Snow Launcher** en main : un viseur apparaît au centre de l'écran, le joueur tire des boules de neige sur des joueurs debout sur un rocher, et chaque impact fait une explosion de flocons. | Arme « fun » à projectiles, sans dégâts |
| 33–35 s | Entrée dans un chalet décoré (guirlandes, sucres d'orge, cadeaux), un joueur `AFK`. Le joueur passe une **porte-portail lumineuse**, puis l'écran devient entièrement blanc. | Téléportation par portail, avec transition |
| 35–38 s | Intérieur : chalet en rondins, cheminée, chaussettes avec des noms, grand sapin enneigé avec guirlandes vertes en zigzag, **24 cadeaux numérotés** sous le sapin. La caméra descend du haut du sapin vers les cadeaux. Popup : « **CADEAU DU 2 DÉCEMBRE** — Tu as reçu : 10 crédits — Clique sur un cadeau sous le sapin — OUVERTS 2/24 — Déjà ouvert », avec des flèches `<` `>`. Le cadeau n°2 est ouvert. | Calendrier de l'Avent, récompense quotidienne |
| 38–41 s | Fondu au noir, puis dehors : arche géante en sucre d'orge, PNJ « **Le Grinch** » déguisé en Père Noël avec le prompt `E Parler`, tas de cadeaux, bonhomme de neige avec une pelle, sapin lumineux. | PNJ de quête, ProximityPrompt, dialogue |

### Les points faibles de la version de la vidéo (c'est ce qu'on va dépasser)
- **Les cinématiques sont quasi absentes.** L'ouverture d'une case se résume à un flash et un texte, le portail à un écran blanc, le calendrier à un popup.
- **Aucune sensation.** On ne voit ni suspense avant la rareté, ni tremblement de caméra, ni ralenti.
- **Les objets n'ont pas de gameplay.** Le traîneau vole et c'est tout. La boule de neige touche et c'est tout. Le chocolat chaud ne fait rien.
- **Le compagnon ne fait presque rien** à part suivre et éternuer.
- **Le PNJ n'a pas d'histoire visible**, on ne voit qu'un bouton « Parler ».
- **Rien de collectif.** Chacun joue dans son coin, aucun moment où tout le serveur vit la même chose en même temps.

---

## Partie B — LE PROMPT

Copie tout ce qui se trouve entre **▼▼▼ DÉBUT** et **▲▲▲ FIN**, puis colle-le dans une IA (Claude, etc.) ou donne-le à un dev.

**▼▼▼ DÉBUT DU PROMPT ▼▼▼**

Tu es un développeur Roblox senior (Luau, Roblox Studio, Rojo) et un game designer spécialisé dans les jeux sociaux (hangout) et les événements saisonniers. Tu vas concevoir puis coder un **événement de Noël complet** pour un jeu social Roblox francophone. Le joueur doit avoir l'impression d'entrer dans un film de Noël : chaque action importante (acheter, ouvrir, entrer, parler, décoller) a sa mini-cinématique, son son et son retour visuel.

### 0. Règles générales
- Langue du jeu : français. Prévois LocalizationService pour ajouter l'anglais plus tard.
- Le jeu est **100 % original** : on ne reprend ni le nom, ni le logo, ni la map d'un jeu existant, et **aucun personnage sous licence** (pas de Grinch, par exemple). On crée nos propres personnages.
- Le **serveur fait autorité** sur l'économie, l'inventaire, le hasard (RNG), le temps et les déplacements suspects. Le client ne fait que l'affichage.
- Le jeu marche sur PC, mobile, tablette et console (ContextActionService, boutons tactiles, manette).
- Code en Luau strict (`--!strict`), modulaire, commenté en français, sans code mort.
- Performance : StreamingEnabled, budget de particules, 3 niveaux de qualité (choisi automatiquement selon l'appareil et modifiable dans les réglages).

### 1. Architecture technique

Structure Rojo :

```
src/
  ReplicatedStorage/
    Shared/
      Config/              -- toutes les données du jeu, aucune valeur en dur ailleurs
        Items.lua          -- tous les objets (id, nom, rareté, type, effets)
        Rarities.lua       -- couleurs, sons, VFX, durée de cinématique par rareté
        LootTables.lua     -- probabilités des cases
        Shop.lua           -- prix, catégories, offres limitées, dates de fin
        Advent.lua         -- récompense de chaque jour (1 à 24)
        Dialogues.lua
        Quests.lua
      Net.lua              -- déclaration centralisée de tous les RemoteEvent/RemoteFunction
      Signal.lua
      Util/                -- Tween, Spring, Bezier, Format (nombres, temps)
    Assets/                -- modèles, VFX, sons
  ServerScriptService/
    Services/
      DataService.lua          -- ProfileStore : sauvegarde, session lock, migration de schéma
      CurrencyService.lua
      InventoryService.lua
      ShopService.lua
      CaseService.lua
      AdventService.lua
      CompanionService.lua
      SleighService.lua
      SnowballService.lua
      QuestService.lua
      LiveEventService.lua
      PlotService.lua
      MonetizationService.lua  -- MarketplaceService.ProcessReceipt idempotent
      AntiCheatService.lua
    Main.server.lua
  StarterPlayer/StarterPlayerScripts/
    Controllers/
      CinematicController.lua
      UIController.lua
      HotbarController.lua
      ShopController.lua
      CaseOpeningController.lua
      AdventController.lua
      CompanionController.lua
      SleighController.lua
      SnowballController.lua
      DialogueController.lua
      AmbianceController.lua   -- neige, aurores, sons d'ambiance, buée, givre
      FootstepController.lua
    Main.client.lua
```

- Un seul module `Net` déclare tous les remotes. Côté serveur, chaque remote a un **rate-limit** (par exemple 10 appels par seconde au maximum) et une **validation du type de chaque argument**.
- Données joueur (schéma versionné) :

```lua
{
	Version = 1,
	Credits = 0,
	FrostShards = 0,                 -- « Éclats de givre » (doublons convertis)
	Inventory = {},                  -- [itemId] = quantité
	Equipped = { Title = nil, Font = nil, Companion = nil },
	Cases = { christmas = 0 },
	Pity = { christmas = { Epic = 0, Legendary = 0 } },
	Collection = {},                 -- [itemId] = true, pour le Livre de collection
	Advent = { Year = 2026, Opened = 0, Streak = 0, CatchUpTickets = 0 }, -- Opened = bitmask des 24 jours
	Companion = { Name = "Flocon", Level = 1, XP = 0, Hat = nil, Scarf = nil },
	Quests = {},
	Stats = { SnowballHits = 0, SleighRings = 0, PlayTime = 0, CasesOpened = 0 },
	Plot = { Decorations = {} },
	ReceiptsProcessed = {},          -- PurchaseId déjà traités (achats Robux)
}
```

### 2. Le hub de Noël (ambiance)
Dans la vidéo : map de nuit sous la neige, sapin géant à guirlandes, feu de camp, forêt, patinoire.

Ce qu'on fait en mieux :
- **Éclairage** : `Lighting.Technology = Future`, Atmosphere (densité ~0,35, brume bleu nuit), ColorCorrection légèrement froide, Bloom doux sur les guirlandes, DepthOfField léger, ciel de nuit étoilé personnalisé.
- **Aurores boréales** animées dans le ciel : des Beams avec une texture qui défile (`TextureSpeed`), dont la couleur change lentement.
- **Neige sur 3 couches** : flocons proches (ParticleEmitter attaché à la caméra), flocons moyens et brume au loin. L'intensité change toutes les quelques minutes (petite neige ou tempête), avec du vent : `Workspace.GlobalWind` fait bouger les arbres et les particules qui ont `WindAffectsDrag`.
- **Guirlandes vivantes** : les ampoules (Neon + PointLight) clignotent en séquences (chenillard, vague, scintillement) et **suivent le rythme de la musique** de la zone, en lisant `Sound.PlaybackLoudness` côté client.
- **Traces de pas dans la neige** : des Decals qui s'effacent en 20 s, recyclés via un pool. **Bruit de pas** différent selon le sol (neige qui crisse, bois, glace).
- **Buée** qui sort de la bouche des avatars dehors (petit ParticleEmitter sur la tête), et qui disparaît à l'intérieur des chalets.
- **Chaleur du feu de camp** : si on reste longtemps loin d'un feu, un léger givre apparaît sur les bords de l'écran (ImageLabel dont la transparence baisse peu à peu). En s'approchant du feu, le givre fond et on entend le crépitement en 3D. C'est purement cosmétique, jamais une punition.
- **Patinoire** avec une vraie glisse (friction réduite via `CustomPhysicalProperties`, ou un contrôleur avec inertie), des traces de patins et des emotes de patinage (pirouette, glissade).
- **Musique par zone** (SoundGroups et fondu enchaîné quand on change de zone) : un thème festif orchestral pour le hub, une boîte à musique calme pour la forêt, du jazz de Noël au coin du feu pour le chalet.
- **Jauge « Esprit de Noël » du serveur** : plus les joueurs du serveur jouent (boules de neige lancées, cadeaux ouverts, quêtes faites), plus le sapin géant s'illumine, de 0 à 100 %. À 100 % : feu d'artifice, et tout le serveur gagne des crédits en bonus pendant 10 minutes.

### 3. Les cinématiques (le cœur de la version x1000)
Crée un `CinematicController` réutilisable :
- Une séquence est une liste de keyframes `{ CFrame, FOV, Duration, EasingStyle, EasingDirection }`, plus des événements placés dans le temps (jouer un son, lancer un VFX, afficher un texte).
- La caméra suit des **courbes lissées** (Bézier ou Catmull-Rom), pas des tweens linéaires d'un point à l'autre.
- `Camera.CameraType = Enum.CameraType.Scriptable` pendant la séquence. La caméra est **toujours restaurée** à la fin, même si le joueur meurt, réapparaît ou quitte.
- Les contrôles sont coupés via `PlayerModule:GetControls():Disable()`. Des barres noires de cinéma glissent en haut et en bas. Un bouton « Passer » est toujours disponible dès la deuxième fois. Un shake caméra réglable (bruit de Perlin) est disponible.
- Toutes les cinématiques sont **locales** (seul le joueur concerné les voit), sauf celles de l'événement live.

Les cinématiques à faire :
1. **Arrivée dans le jeu** (première connexion de la journée, 8 s, peut être passée) : la caméra part du ciel au milieu des aurores, descend à travers la neige, passe entre les guirlandes du sapin géant et finit derrière le joueur. Le titre de l'événement s'écrit en lettres de neige, avec le compte à rebours « J-22 avant Noël ».
2. **Achat au shop** : l'objet acheté sort de la vitrine en 3D (ViewportFrame) et tourne sur lui-même, avec des confettis et un son « ding ». La monnaie dépensée s'envole du compteur.
3. **Ouverture d'une case** : voir la section 6, c'est la cinématique la plus importante.
4. **Décollage du traîneau** : plan large de côté, les rennes piaffent, puis la caméra suit le traîneau en contre-plongée au décollage et le FOV s'élargit avec la vitesse.
5. **Passage du portail** : au lieu d'un simple écran blanc, la caméra est aspirée dans un tourbillon de flocons (FOV de 70 à 120, avec flou), puis un flash. On réapparaît dans le chalet avec un plan qui descend du haut du sapin jusqu'aux cadeaux (comme dans la vidéo, mais fluide), et le DepthOfField fait la mise au point sur le cadeau du jour.
6. **Cadeau du calendrier** : le cadeau du jour s'illumine et se soulève, la caméra s'approche, le ruban se défait et la récompense sort.
7. **Dialogue avec un PNJ** : champ/contre-champ (caméra sur le PNJ quand il parle, sur le joueur quand il répond), fond légèrement flouté.
8. **Événement live du 24 décembre** (section 10) : cinématique synchronisée pour tous les joueurs du serveur au même moment.
9. **Jour 24 du calendrier** : cinématique finale spéciale. Le toit du chalet s'ouvre, l'étoile du sapin monte dans le ciel et devient une vraie étoile.

### 4. La boutique (Shop)
Dans la vidéo : onglets Home / Time / Crédit, recherche, filtre « Owned », catégories Gear / Cases / Passes / Fonts, bandeau « Édition limitée — jusqu'à la fin de Noël », 4 objets NEW.

On garde exactement cette structure (elle est bonne) et on ajoute :
- **Aperçu 3D** de chaque objet dans un ViewportFrame qui tourne doucement, et un bouton « Essayer » qui équipe l'objet pendant 30 s en aperçu, visible seulement par toi.
- **Vrai compte à rebours** sur le bandeau limité (« Disparaît dans 21 j 04 h 12 min »), calculé avec l'heure serveur (`workspace:GetServerTimeNow()`).
- **Offres du jour** : 3 objets en promo, les mêmes pour tout le monde, choisis avec une seed égale au numéro du jour.
- **Packs** (par exemple : Pack Traîneau = Sleigh + 2 Christmas Case à prix réduit).
- **Offrir à un ami** présent sur le serveur, avec une animation de cadeau qui vole jusqu'à lui.
- Onglet **Time** : récompenses de temps de jeu à 10, 30, 60 et 120 minutes, avec une barre de progression animée.
- Onglet **Crédit** : achat de crédits en Robux (Developer Products).
- Le haut de la fenêtre enneigé avec une guirlande animée (déjà dans la vidéo), plus des **flocons qui tombent dans l'interface** et s'accumulent un peu sur les boutons.
- Au survol, l'objet se soulève, brille de la couleur de sa rareté et joue un petit son.
- Chaque achat est vérifié côté serveur : le prix est lu dans `Config/Shop.lua` sur le serveur et n'est jamais envoyé par le client.

### 5. Les objets de Noël (Gear)

#### 5.1 Snow Launcher (lance-boules de neige)
Dans la vidéo : un viseur au centre, un tir, une explosion de flocons et un cooldown de 30 s affiché sur le slot.

En mieux :
- **Tir chargé** : en maintenant le bouton, la boule grossit (de petite à énorme). Pendant la charge, une **ligne de visée** montre la trajectoire en cloche.
- **Munitions au lieu d'un long cooldown** : 6 boules, puis on recharge en se baissant pour ramasser de la neige (animation, touche R ou bouton tactile).
- **Quand un joueur est touché** : explosion de flocons, un son « ploc », un petit recul, et la victime voit **de la neige éclaboussée sur son écran** qui coule et fond en 2 s. Jamais de dégâts.
- **Impact au sol ou sur un mur** : une tache de neige (Decal) qui fond.
- **Mode pacifique** dans les réglages : un joueur peut refuser d'être touché, les boules le traversent alors. C'est la protection anti-harcèlement.
- **Arène de bataille de boules de neige** : 2 équipes, des manches de 3 minutes, des forts de neige destructibles, un classement du serveur.
- Côté dev : le client affiche la boule tout de suite, sans latence ressentie, et détecte lui-même le touché. Il envoie au serveur l'origine, la direction, la charge et la cible touchée. Le serveur valide : cooldown et munitions, origine à moins de 5 studs de la tête du tireur, distance cohérente entre la trajectoire et la position de la cible côté serveur (avec une tolérance), cible pas en mode pacifique. Ensuite il diffuse l'impact à tous les clients pour les effets.

#### 5.2 Snowman (bonhomme de neige compagnon)
Dans la vidéo : il suit le joueur, s'active avec ON/OFF et éternue « ATCHOUM ! ».

En mieux, un vrai personnage :
- **Machine à états** : `Suivre`, `Attendre`, `S'asseoir`, `Danser` (il copie tes emotes), `Réagir`, `Dormir` (si tu es AFK, avec des « Zzz »).
- **Réactions** : il saute de joie quand tu ouvres une case, reste **bouche bée sur un Épique** et **s'évanouit sur un Légendaire**. Il fond un peu et râle près du feu (« Trop chaud !! »). Il éternue dans la tempête de neige (bulle « ATCHOUM ! » qui apparaît avec TweenService, la neige s'envole de son chapeau). Il lance une mini boule de neige sur les joueurs qui te touchent.
- **Personnalisable** : nom (filtré avec `TextService:FilterStringAsync`), chapeau, écharpe, nez, couleur des boutons. Les accessoires se débloquent avec les cases et les quêtes.
- **Niveaux** : il gagne de l'XP quand tu joues. Au niveau 10, il peut monter avec toi dans le traîneau. Au niveau 20, il laisse une traînée de flocons en marchant.
- **Tutoriel** : au début, c'est lui qui guide le nouveau joueur avec des bulles (« Viens, le sapin est par là ! »).
- Côté dev : chaque client crée les modèles des compagnons de tous les joueurs. Le serveur ne réplique que l'état (équipé ou non, apparence, nom) via des attributs. Déplacement avec `AlignPosition` et `AlignOrientation` vers un point derrière le joueur, un saut pour suivre les changements de hauteur, et une téléportation s'il est à plus de 60 studs.

#### 5.3 Sleigh (traîneau volant)
Dans la vidéo : un traîneau rouge et or qui vole avec une traînée de flocons, le bonhomme de neige à côté.

En mieux :
- Tiré par des **rennes originaux** (couleur du nez lumineux au choix), avec des **clochettes** dont le son monte avec la vitesse.
- **2 places** : tu peux inviter un ami (ProximityPrompt « Monter avec [pseudo] »).
- **Contrôles** : accélérer, freiner, monter, descendre, **boost** (jauge qui se recharge) et **tonneau** avec une traînée d'étoiles.
- Traînée de flocons et d'aurore derrière le traîneau, dont la couleur dépend des objets équipés.
- **Courses d'anneaux** dans le ciel, en contre-la-montre, avec un classement du serveur et un top mondial de la semaine (OrderedDataStore).
- **Mission livraison** : déposer des cadeaux dans les cheminées des chalets de la map en un temps limité, pour gagner des crédits.
- **Zones sans vol** (intérieurs, spawn) : atterrissage automatique en douceur.
- Côté dev : le modèle bouge avec `LinearVelocity` et `AlignOrientation`. La **NetworkOwnership est donnée au conducteur** pour une conduite fluide. Le serveur vérifie la vitesse maximale et la cohérence des positions toutes les 0,5 s.

#### 5.4 Les objets des cases doivent tous servir à quelque chose
- **Candy Cane** (Commun) : se tient comme une canne, avec une emote « danse à la canne ».
- **Hot Chocolate** (Peu commun) : se boit (animation et vapeur), enlève tout de suite le givre de l'écran et donne une moustache de chocolat pendant 10 s.
- **Snow Globe** (Rare) : quand on la secoue, une mini tempête de neige tourne autour de toi pendant 8 s, visible par tout le monde.
- **Nutcracker** (Épique) : un casse-noisette qui marche au pas à côté de toi et joue du tambour quand tu fais une emote.
- Ajoute 6 à 10 objets originaux de plus, par exemple : une boule à facettes en glace, une guirlande-lasso, un chapeau-sapin qui s'illumine, des ailes de flocons (Légendaire), une aura d'aurore boréale (Mythique).

### 6. Christmas Case (ouverture de cadeau) — la cinématique phare
Dans la vidéo : un cadeau géant, un flash blanc, l'objet qui flotte au-dessus de la tête, le nom et la rareté en haut à gauche, un anneau de la couleur de la rareté au sol, et le compteur x5, x4, x3…

En mieux, une séquence d'environ 4 s (1,5 s pour les Communs pour ne pas lasser, plus une option « ouverture rapide ») :
1. Le cadeau tombe du ciel sous un petit parachute en ruban et atterrit devant le joueur dans un nuage de neige.
2. La caméra passe en plan rapproché, en légère contre-plongée, et le fond s'assombrit (ColorCorrection et DepthOfField).
3. Le cadeau **tremble de plus en plus fort**. Des étincelles colorées s'échappent des fentes : blanc, puis vert, puis bleu… jusqu'à **s'arrêter sur la couleur de la rareté obtenue**. C'est le moment de suspense, comme une machine à sous.
4. Le ruban se dénoue, le couvercle s'envole en tournant et une **colonne de lumière** de la couleur de la rareté monte vers le ciel. À partir d'Épique, les autres joueurs la voient de loin.
5. L'objet sort, tourne sur lui-même et se pose dans les mains du joueur. Le nom et la rareté s'écrivent avec un effet de lettres qui tombent, et l'anneau au sol (comme dans la vidéo) pulse.
6. La suite dépend de la rareté :
   - **Commun / Peu commun** : des confettis simples.
   - **Rare** : une explosion de flocons bleus et un son cristallin.
   - **Épique** : un ralenti de 0,5 s, un nuage violet (comme dans la vidéo) et un shake caméra.
   - **Légendaire** : un ralenti, un écran doré, une **annonce dans le chat et une bannière pour tout le serveur** (« 🎉 [Joueur] a obtenu [Objet] LÉGENDAIRE ! »), et le compagnon s'évanouit.
   - **Mythique** : la nuit devient jour pendant 3 s autour du joueur, une aurore jaillit, et une **annonce est envoyée sur tous les serveurs** (MessagingService).

Autour de l'ouverture :
- **Ouvrir x5 d'un coup** : 5 cadeaux alignés s'ouvrent l'un après l'autre, le meilleur en dernier.
- **Doublons** : convertis en « Éclats de givre », qu'on dépense à l'atelier du lutin pour choisir un objet précis. Personne ne reste frustré.
- **Pity** : un Épique est garanti au plus tard à la 20ᵉ ouverture, un Légendaire au plus tard à la 80ᵉ. Le compteur est affiché.
- **Livre de collection** : toutes les silhouettes des objets de l'événement. Le compléter à 100 % donne le titre « Collectionneur de Noël » et des crédits.
- **Raretés et couleurs** : Commun blanc, Peu commun vert, Rare bleu, Épique violet, Légendaire or, Mythique arc-en-ciel animé (UIGradient qui tourne).
- **Taux proposés** (affichés dans l'interface) : Commun 55 %, Peu commun 25 %, Rare 13 %, Épique 5,5 %, Légendaire 1,4 %, Mythique 0,1 %.
- Le tirage se fait **uniquement côté serveur** :

```lua
-- CaseService (serveur) : tirage pondéré
local RNG = Random.new()

-- lootTable = { { Rarity = "Commun", Weight = 55 }, { Rarity = "PeuCommun", Weight = 25 }, ... }
-- (tableau ordonné : l'ordre est fixe, donc le tirage est fiable)
local function rollRarity(lootTable: { { Rarity: string, Weight: number } }): string
	local total = 0
	for _, entry in lootTable do
		total += entry.Weight
	end
	local pick = RNG:NextNumber() * total
	for _, entry in lootTable do
		pick -= entry.Weight
		if pick < 0 then
			return entry.Rarity
		end
	end
	return lootTable[#lootTable].Rarity
end
-- Ensuite : appliquer le pity (forcer au minimum Épique / Légendaire si le compteur est atteint),
-- tirer un objet de cette rareté, sauvegarder, PUIS envoyer le résultat au client pour la cinématique.
```

- **Règles Roblox obligatoires** : un objet aléatoire qu'on peut acheter avec des Robux (directement ou avec une monnaie achetée en Robux) doit **afficher ses probabilités avant l'achat**. Il faut aussi vérifier `PolicyService:GetPolicyInfoForPlayerAsync(player).ArePaidRandomItemsRestricted` : si c'est `true`, ce joueur ne peut pas acheter de case et n'en obtient qu'en jouant (calendrier, quêtes, temps de jeu).

### 7. Calendrier de l'Avent (le chalet du sapin)
Dans la vidéo : un portail lumineux, puis un chalet avec un sapin et 24 cadeaux numérotés, et le popup « Cadeau du 2 décembre — 10 crédits — Ouverts 2/24 — Déjà ouvert ».

En mieux :
- La cinématique d'entrée de la section 3, point 5.
- **Un chalet vivant** : la cheminée crépite, les **chaussettes portent les pseudos des joueurs présents sur le serveur** (créées dynamiquement), la neige tombe derrière les fenêtres, une horloge affiche le compte à rebours jusqu'à Noël, un chat dort près du feu.
- **Chaque jour a son cadeau et son animation** : un jour il explose en confettis, un autre un petit renne en sort, un autre il s'envole…
- **Récompenses de plus en plus grosses** : crédits du jour 1 au jour 6, une Christmas Case au jour 7, un accessoire de compagnon au jour 12, un titre animé au jour 18, et au jour 24 un **objet Légendaire exclusif** qui ne sera jamais revendu.
- **Série** : bonus quand on ouvre plusieurs jours d'affilée.
- **Rattrapage** : un jour manqué peut être rattrapé avec un « Ticket de rattrapage » gagné en quête (pas acheté).
- Le jour est calculé **côté serveur**, jamais avec l'heure du client :

```lua
-- AdventService (serveur)
local function currentAdventDay(): number?
	local t = os.date("!*t", os.time() + 3600) -- UTC+1 = heure de Paris en décembre
	if t.month ~= 12 or t.day > 24 then
		return nil
	end
	return t.day
end

local function isOpened(mask: number, day: number): boolean
	return bit32.btest(mask, bit32.lshift(1, day - 1))
end

local function markOpened(mask: number, day: number): number
	return bit32.bor(mask, bit32.lshift(1, day - 1))
end
```

- **Interface** : le popup de la vidéo (flèches `<` `>`, « OUVERTS x/24 »), plus une grille des 24 jours avec un cadenas sur les jours à venir et un aperçu flouté de leur récompense.

### 8. PNJ, histoire et quêtes
Dans la vidéo : un PNJ « Le Grinch » avec le prompt `E Parler`, sans histoire visible.

En mieux, avec un personnage original (le Grinch est sous droits d'auteur) : **Givrax, le Voleur de Noël**, une créature des glaces grincheuse qui déteste le bruit des fêtes.
- **Système de dialogue** : le texte s'écrit lettre par lettre avec un petit son, 2 ou 3 choix de réponse, un portrait animé, une caméra en champ/contre-champ et une « voix » en sons de bavardage pitchés.
- **Une histoire en 4 étapes sur décembre** (une étape débloquée chaque semaine) :
  1. **Semaine 1** : Givrax a volé les **24 boules du sapin géant** et les a cachées sur la map. Chasse aux boules avec des indices : certaines sont en haut des arbres, une sous la patinoire, une seulement accessible en traîneau.
  2. **Semaine 2** : aider les lutins (PNJ originaux) avec des livraisons en traîneau et la réparation des guirlandes (mini-jeu où il faut reconnecter les câbles).
  3. **Semaine 3** : l'enquête. On interroge les PNJ et on suit les traces de pas de Givrax dans la neige, qui brillent à la lampe torche.
  4. **24 décembre** : l'événement live (section 10).
- **Autres PNJ** : un lutin marchand (l'atelier des Éclats de givre), une grand-mère qui donne des quêtes de chocolat chaud, un bonhomme de neige géant qui raconte des blagues.
- **Quêtes** quotidiennes (3 par jour) et hebdomadaires, par exemple : « Touche 20 joueurs avec une boule de neige », « Termine 3 courses de traîneau », « Bois un chocolat chaud au coin du feu ».
- Côté dev : ProximityPrompt (`E Parler`), dialogues dans `Config/Dialogues.lua`, et un `QuestService` serveur qui écoute les signaux des autres services (`SnowballService.Hit`, `SleighService.RingPassed`, `CaseService.Opened`…).

### 9. Social : titres, polices, chalet perso
Dans la vidéo : le tag « CONTENT-CREATOR » au-dessus du pseudo, la catégorie « Fonts » au shop, les boutons « Déverrouiller / Réglages — Gérer ta place », une emote coucou.

En mieux :
- **Titres de Noël** au-dessus du pseudo (« Lutin en chef », « Roi de la boule de neige », « Pilote de traîneau »), avec un **dégradé animé** (UIGradient qui défile) et une petite icône.
- **Polices** pour le pseudo (catégorie Fonts) et **effets de nom** (lettres enneigées, scintillement).
- **Ton chalet** : des décorations de Noël à poser (sapin, guirlandes, cheminée), la porte verrouillable comme dans la vidéo, la visite des chalets des autres, et un **concours du plus beau chalet** chaque soir (vote des joueurs du serveur, avec récompense).
- **Emotes de Noël** : boule de neige lancée dans le dos, danse des lutins, patinage, et l'**ange dans la neige** (on s'allonge et on laisse une vraie empreinte d'ange dans la neige).
- **Mode photo** : caméra libre, filtres (neige, vintage, nuit polaire), cadres de Noël, interface masquée.
- **Offrir un cadeau** à un autre joueur : un objet de ton inventaire, emballé, qu'il ouvre avec une petite animation.

### 10. L'événement live du 24 décembre (le moment que tout le monde va filmer)
- **Compte à rebours sur tous les serveurs** jusqu'à une heure fixe (par exemple le 24 décembre à 20 h, heure de Paris), avec des annonces 1 h, 10 min et 1 min avant.
- **Cinématique synchronisée** : le ciel se couvre, la musique se coupe, Givrax apparaît en géant au-dessus du sapin et **vole l'étoile**. Tous les joueurs voient la même chose au même moment (synchronisation avec `workspace:GetServerTimeNow()`).
- **Phase en coopération** : tout le serveur lance des boules de neige sur Givrax (barre de vie commune). Il riposte avec des pluies de glaçons à esquiver (zones rouges au sol), et les traîneaux peuvent le poursuivre dans le ciel.
- **Fin** : touché par l'esprit de Noël, Givrax rend l'étoile, qui est replacée sur le sapin. Feu d'artifice géant, la neige devient dorée, et tout le monde reçoit un objet exclusif « J'y étais — Noël 2026 ».
- **Rediffusion** toutes les heures le 24 et le 25 pour ceux qui l'ont raté, avec une récompense moins rare.
- Côté dev : un `LiveEventService` qui déclenche l'événement sur tous les serveurs avec MessagingService, et un état répliqué par attributs sur un dossier `ReplicatedStorage.LiveEvent`.

### 11. Interface (UI/UX)
- On garde le style de la vidéo : panneaux sombres arrondis, haut des fenêtres enneigé avec guirlande lumineuse, bandeaux rouges « Christmas ».
- La **hotbar** de la vidéo (slots numérotés, nom sous l'icône, compteur « x5 », interrupteur ON/OFF), avec en plus un **cooldown circulaire** et les munitions sur le slot.
- Des notifications en haut de l'écran (récompense, quête terminée, annonce du serveur).
- Des animations d'ouverture et de fermeture des fenêtres (échelle et fondu avec TweenService, 0,2 s) et des sons d'interface.
- Raccourcis : `Q` / `E` pour changer d'onglet (comme dans la vidéo), L1 / R1 à la manette, gestes au tactile.
- **Réglages** : qualité graphique, volume de la musique et des effets, mode pacifique, passer les cinématiques déjà vues, et une option accessibilité « réduire les flashs » (un fondu remplace le flash blanc).

### 12. Économie et monétisation (juste, pas pay-to-win)
- On gagne des crédits avec le temps de jeu, les quêtes, le calendrier, les mini-jeux et le concours de chalet.
- **Developer Products** : packs de crédits. **Game Passes** : VIP (titre doré et x1,5 sur les crédits de temps de jeu), traîneau 2 places, un emplacement d'emote en plus.
- `ProcessReceipt` est **idempotent** : on enregistre le `PurchaseId` dans les données du joueur AVANT de renvoyer `PurchaseGranted`. Si la sauvegarde échoue, on renvoie `NotProcessedYet`.
- Les objets limités sont cosmétiques ou juste pour le fun, ils ne donnent aucun avantage.

### 13. Sécurité et anti-triche
- On ne fait jamais confiance au client : les prix, raretés, récompenses, dates et positions sont décidés par le serveur.
- Rate-limit et validation des types sur chaque remote.
- Traîneau : contrôle de la vitesse maximale et de la distance parcourue. Au-delà, le joueur est remis à sa dernière position valide.
- Boules de neige : cooldown et munitions gérés côté serveur.
- Données : ProfileStore avec session lock, pour qu'aucun objet ne puisse être dupliqué.

### 14. Plan de développement (dans cet ordre)
1. **Base** : projet Rojo, `Net`, `DataService`, `CurrencyService`, `InventoryService`, interface de base et hotbar.
2. **Ambiance du hub** (éclairage, neige, guirlandes, sons), `CinematicController` et cinématique d'arrivée.
3. **Shop** complet.
4. **Christmas Case** avec sa cinématique d'ouverture et le Livre de collection.
5. **Snow Launcher** et **compagnon bonhomme de neige**.
6. **Traîneau** et courses d'anneaux.
7. **Calendrier de l'Avent** et chalet.
8. **PNJ**, dialogues, quêtes et histoire de Givrax.
9. **Social** : titres, polices, chalets, mode photo.
10. **Événement live** du 24 décembre.
11. **Finitions** : sons, performances sur mobile, accessibilité, tests à plusieurs (Studio, onglet Test, 4 joueurs).

À chaque étape, donne-moi le code complet des fichiers concernés, la liste des objets à créer dans Studio (modèles, sons, VFX avec leurs propriétés), et comment tester.

### 15. Critères de réussite
- Chaque action importante (acheter, ouvrir, entrer, parler, décoller) a un retour visuel, sonore et caméra.
- Une ouverture de case Épique donne envie d'être filmée.
- Un nouveau joueur comprend quoi faire en moins de 30 secondes, grâce au compagnon qui le guide.
- 60 FPS sur un PC moyen, plus de 30 FPS sur un téléphone d'entrée de gamme avec la qualité automatique.
- Impossible de dupliquer un objet ou des crédits, même en spammant les remotes.

Commence par me proposer les fichiers de configuration (`Config/Items.lua`, `Config/Rarities.lua`, `Config/LootTables.lua`, `Config/Advent.lua`, `Config/Shop.lua`), puis code l'étape 1.

**▲▲▲ FIN DU PROMPT ▲▲▲**

---

## Partie C — Notes

- **Nom du jeu** : choisis ton propre nom, par exemple « Nuit Givrée », « Village Flocon » ou « Club Hiver ». Ne réutilise pas celui du jeu de la vidéo.
- **Pourquoi pas le Grinch** : c'est un personnage protégé par le droit d'auteur, et Roblox peut retirer un jeu pour ça. Givrax joue exactement le même rôle.
- **Pour aller vite** : donne le prompt à l'IA, puis demande une étape à la fois (« fais l'étape 2 »). Teste chaque étape dans Studio avant de passer à la suivante.
