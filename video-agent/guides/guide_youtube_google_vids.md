# 🎬 Guide Complet YouTube Long-Format : Google Vids + Montage Façon `@melvynxdev` (Orange `#F0640A`)

> **Pour :** L'Ingénieur Damso / FasoFlow  
> **Setup validé :** **Google Vids** (écran seul + téléprompteur IA « Read Along ») + **Téléphone sur trépied** (caméra visage séparée) + **1 clap au début** → montage automatisé par le moteur [`youtube.mjs`](file:///home/antigravity/.agents/skills/youtube-editing/scripts/youtube.mjs) en Orange `#F0640A`.

---

## 1. Pourquoi le montage YouTube de `@melvynxdev` est totalement différent de ses Shorts

Sur TikTok / Reels, on a 1,5 seconde pour arrêter le scroll : papier texturé, sous-titres permanents, vitesse `1.15–1.22x`, glitch RGB et musique rythmée.

Sur **YouTube (10 à 25 minutes)**, faire la même chose épuise le spectateur en 90 secondes. L'analyse des dernières vidéos de `@melvynxdev` (`HGT2HY4OQrI`, `iLFdNFuuQMA`, `Eps7qpV4rmk` — 9 à 27 min) montre l'exact opposé :

| Élément | Shorts / Reels (`short-editing`) | YouTube Long (`youtube-editing` FasoFlow) |
|---|---|---|
| **Format** | `1080×1920` (9:16) | `1920×1080` (16:9, 30 fps) |
| **Fond** | Papier texturé chaud `#ECEAE2` | Blanc pur apaisant `#F5F5F4` |
| **Transitions** | Coupes franches (1 frame) + 1 glitch RGB | Glissements fluides de `0.6 s` entre 3 vues |
| **Les 3 vues** | Plein papier / Split / Plein visage | `screen` (écran plein + petit carré visage en bas-gauche), `split` (écran gauche + visage droite en cartes arrondies `26px`), `cam` (plein visage) |
| **Sous-titres** | Permanents mot à mot | **Aucun** (jamais de sous-titres sur 15 min) |
| **Musique** | Lit calme `-20 dB` sous la voix | **Aucune musique** (voix propre `-14 LUFS` + rares pops discrets à `-22 dB` sur les visuels clés) |
| **Visuels** | Tableaux en continu | Seulement 4–8 visuels clés qui apparaissent sur le mot exact en **Orange `#F0640A`** (logos, étapes, captures web réelles) |
| **Structure** | 45–60 s d'un bloc | Hook ultra-court (`20–50 s`) + **7 à 12 chapitres** de 1 à 2,5 min chacun |

---

## 2. Préparation de ton setup avant d'appuyer sur « Enregistrer » (5 minutes)

### A. L'écran d'ordinateur (Google Vids)
1. **Résolution & lisibilité :** passe ton navigateur / éditeur à **125 % ou 150 % de zoom** (sur YouTube mobile, personne ne peut lire du texte minuscule !).
2. **Propreté de l'écran :** ferme les onglets perso, cache la barre de favoris (`Ctrl+Shift+B`), active le mode **Ne pas déranger** (zéro notification WhatsApp/email en plein tuto).
3. **Ouvre Google Vids :** va sur `vids.new` dans Chrome (sur ordinateur).
4. **Prépare ton Téléprompteur IA (« Read Along ») :**
   - Dans Google Vids, clique sur **Enregistrer** → **Studio d'enregistrement**.
   - Choisis le mode **« Écran uniquement »** *(IMPORTANT : ne coche PAS « Écran et caméra » — la caméra, c'est ton téléphone qui la filme en qualité 10× supérieure !)*.
   - Laisse le **micro du PC activé** pendant l'enregistrement Google Vids : même si la voix finale viendra de ton téléphone, ce son témoin permet à notre script `--auto-sync` de synchroniser les deux vidéos au centième de seconde grâce au clap !
   - Colle ton **plan à puces** (pas un roman mot à mot !) dans le panneau **Script / Téléprompteur** de Google Vids et active le mode **Read Along** (le texte défile automatiquement au rythme de ta voix et s'arrête quand tu t'arrêtes).

### B. Ton téléphone sur trépied (Caméra visage)
1. **Orientation :** **PAYSAGE (Horizontal 16:9)** — très important pour YouTube !
2. **Résolution :** **1080p à 30 fps** *(ne filme pas en 4K60 : fichiers 4× plus lourds pour aucun gain visible sur un export YouTube 1080p)*.
3. **Placement :** pose le téléphone juste au-dessus ou juste à côté de ton écran principal, objectif à hauteur de tes yeux.
4. **Cadrage (pour que les 3 vues Melvynx soient parfaites) :**
   - Place-toi **bien au centre** horizontalement.
   - Laisse **15 à 20 % d'air au-dessus de ta tête** et cadre jusqu'au milieu de la poitrine (comme ça le petit carré `260×260` en vue `screen` ET la carte verticale `528×704` en vue `split` encadrent parfaitement ta tête sans jamais la couper).
5. **Lumière :** fais face à une fenêtre ou une lampe douce devant toi (jamais la fenêtre derrière ton dos).
6. **Son :** parle à 40–60 cm du téléphone (ou utilise un micro-cravate branché sur le téléphone). C'est la piste audio du téléphone qui sera gardée et normalisée à `-14 LUFS`.

---

## 3. Contourner intelligemment la limite des 10 minutes de Google Vids

Google Vids limite chaque clip du studio d'enregistrement à **10 minutes** (et un projet Vids à 30 minutes).  
**C'est en fait un avantage énorme pour la qualité :** les meilleures vidéos YouTube de Melvynx (14–20 min) sont naturellement découpées en **2 blocs de 7–8 minutes** (ou 3 blocs de 6 min).

### Ta routine exacte pendant le tournage :
1. **Lance l'enregistrement sur le téléphone** (il peut tourner en continu pendant les 15–20 min, ou 1 prise par bloc).
2. **Lance l'enregistrement Écran dans Google Vids** (Bloc 1 : chapitres 1 à 4, ~7–8 min).
3. **Fais UN SEUL CLAP SEC dans tes mains** face à la caméra et au micro PC, attends 1 seconde de silence, puis attaque ton Hook directement ! *(Le moteur coupe automatiquement le clap et tout ce qu'il y a avant ton premier mot.)*
4. **Parle sans jamais stresser sur les erreurs :**
   - Tu bafouilles ? Ne coupe pas la caméra ! Fais **1 seconde de silence** et reprends la phrase proprement avec énergie. Le moteur supprime automatiquement tous les silences > 0,35 s, les « euh / hum », et on retire les phrases ratées en 1 ligne.
   - Quand tu montres quelque chose d'important à l'écran, **fais bouger la souris ou clique clairement** : le moteur détecte l'activité écran et bascule automatiquement sur la vue `screen`.
   - Quand tu expliques un concept clé ou une conclusion, **regarde la lentille du téléphone** pendant 10–15 secondes sans toucher à l'écran : le montage passe en vue `split` ou plein visage `cam`.
5. **Si ta vidéo dépasse 9 minutes :** arrête le Clip 1 dans Google Vids, démarre le Clip 2, refais **1 clap sec**, et continue les chapitres 5 à 7 !

---

## 4. Export vers Google Drive (2 minutes)

1. Dans Google Vids : clique **Fichier → Télécharger → MP4 (1080p)** (ou sauvegarde directement dans ton Google Drive) et nomme le fichier :  
   - `youtube-<sujet>-screen.mp4` *(ou `-screen-part1.mp4` et `-screen-part2.mp4` si tu as fait 2 blocs — je les colle automatiquement avant le montage !)*.
2. Depuis ton téléphone : envoie la vidéo visage dans le même dossier Google Drive sous le nom :  
   - `youtube-<sujet>-cam.mp4`.

---

## 5. Ce que je fais automatiquement dès que tes 2 rushs sont sur Drive

Dès que tu me dis **« Monte ma vidéo YouTube `<sujet>` depuis Drive »**, voici la chaîne exacte exécutée avec le moteur [`youtube.mjs`](file:///home/antigravity/.agents/skills/youtube-editing/scripts/youtube.mjs) adapté à **FasoFlow** :

1. **Téléchargement Drive** des deux rushs (`screen.mp4` + `cam.mp4`, fusion automatique si tu as fait 2 clips Google Vids).
2. **Synchro automatique par clap (`--auto-sync`) :**
   ```bash
   node .agents/skills/youtube-editing/scripts/youtube.mjs init video-agent/edits/youtube-<slug> \
     --screen screen.mp4 --cam cam.mp4 --auto-sync --audio cam
   ```
3. **Transcription mot-à-mot hors-ligne (`words`)** avec `whisper.cpp` (français).
4. **Détection des silences + activité écran (`plan`)** : suppression de tous les blancs, des « euh/hum », du clap d'intro et de toutes tes reprises ratées.
5. **Chorégraphie des 3 vues + 4 à 8 visuels Orange `#F0640A`** :
   - Intro (`0:00–0:35`) en plein visage `cam` + 1 visuel choc.
   - Démos en `screen` (grand écran + ton visage en carré arrondi en bas à gauche).
   - Explications en `split` (écran à gauche + visage à droite en cartes arrondies sur fond `#F5F5F4`).
   - Conclusions & CTA **FasoFlow** en `cam`.
6. **Rendu 1080p + voix normalisée `-14 LUFS` + planche de contrôle (`stills`)** + génération automatique de tes **Timecodes YouTube** et de ta **Description SEO** avec le lien `/ressources/find?q=<MOT-CLE>` dès la ligne 1 !
7. **Dépôt du fichier final MP4 + description + chapitres directement sur ton Google Drive.**

---

## 6. Checklist express avant chaque tournage YouTube

- [ ] Navigateur / terminal zoomé à **125–150 %**, mode *Ne pas déranger* activé
- [ ] Google Vids sur **Écran uniquement** + micro PC ON + téléprompteur **Read Along** chargé
- [ ] Téléphone en **Horizontal 1080p 30fps**, centré, 15–20 % d'air au-dessus de la tête
- [ ] **1 clap sec** au début de chaque bloc avant de parler
- [ ] Mot-clé **FasoFlow** annoncé clairement vers la fin + ressource prête dans `fasoflow-ressources`
