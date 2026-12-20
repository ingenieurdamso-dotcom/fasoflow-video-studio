# FasoFlow Video Studio

**Studio open-source de montage vidéo automatisé par IA — par L'Ingénieur Damso & FasoFlow.**

Transforme un rush brut smartphone (Shorts / Reels / TikTok 9:16) ou un double enregistrement écran + caméra (YouTube 16:9 via Google Vids) en vidéo montée propre, rythmée et prête à publier — **100 % gratuit, hors-ligne et sans Premiere Pro**.

---

## Ce que ce studio sait faire

- **Shorts / Reels / TikTok (9:16, 1:1, 16:9)** : transcription mot à mot en français via `whisper.cpp`, découpe automatique des silences, accélérations légères, tableaux animés sur papier texturé (compteurs, terminaux, flèches, logos, fenêtres macOS), sous-titres dynamiques mot à mot, musique calme et normalisation audio **-14 LUFS**.
- **YouTube Long (16:9)** : montage propre sur fond clair à partir de 2 rushs séparés (écran + caméra), avec **synchronisation audio automatique par clap (`--auto-sync`)**, découpe des blancs et transitions fluides entre écran large, split-screen et face caméra.
- **Écriture & Veille** : génération de scripts calibrés à ta voix (`voice.md`), découpage d'une vidéo longue en Shorts (`clips`), copie et mesure d'un style de montage (`steal`), gestion de B-roll (`broll`) et publication multi-plateformes (`publish`).

## Améliorations spécifiques FasoFlow

Ce dépôt est basé sur le travail open-source [video-agent-skills](https://github.com/Melvynx/video-agent-skills) (licence MIT) et inclut les adaptations FasoFlow :

- **Charte par défaut `fasoflow-orange`** (`#F0640A`, papier chaud `#ECEAE2`, sous-titres `JetBrains Mono` à cheval sur la couture).
- **Support Linux / Cloud renforcé** : correctifs de détection de profil (`HOME()`) et tolérance `nalCheck()` pour encodage OpenH264 sur machines 2 vCPU.
- **Synchronisation YouTube `--auto-sync`** : détection automatique du décalage entre l'enregistrement écran (Google Vids / OBS) et la caméra smartphone par corrélation audio du clap.
- **Documentation & workflow 100 % en français** avec guide complet de tournage YouTube (`video-agent/guides/guide_youtube_google_vids.md`).

---

## Démarrage rapide (3 étapes)

### Prérequis

- **Node.js 20+** (recommandé : Node 22)
- **FFmpeg** (`sudo apt install ffmpeg` sur Linux · `brew install ffmpeg` sur macOS · `winget install Gyan.FFmpeg` sur Windows)
- **yt-dlp** (optionnel, pour `clips`, `steal` et la veille YouTube)

### 1. Cloner et installer le moteur

```bash
git clone https://github.com/ingenieurdamso-dotcom/fasoflow-video-studio.git
cd fasoflow-video-studio
bash install.sh
```

`install.sh` vérifie Node.js et FFmpeg, installe les dépendances du moteur (`playwright-core`, Chromium headless si besoin, `whisper.cpp`, les lits musicaux et les icônes) et prépare `video-agent/voice.md`.

Tu peux revérifier à tout moment l'état du moteur :

```bash
node .agents/skills/short-editing/engine/setup.mjs --check
```

### 2. Personnaliser ta voix et ta charte

- Édite `video-agent/voice.md` (ta niche, ton ton, tes preuves, ton CTA).
- Ajuste si besoin la couleur d'accent dans `video-agent/styles/fasoflow-orange/style.json`.

### 3. Monter ta première vidéo

#### Montage Short / Reel / TikTok (9:16)

Dépose ton rush dans `video-agent/takes/mon-rush.mp4`, puis :

```bash
# 1. Initialiser le projet
node .agents/skills/short-editing/engine/short.mjs init video-agent/edits/short-mon-sujet --source video-agent/takes/mon-rush.mp4

# 2. Transcription mot à mot hors-ligne en français
node .agents/skills/short-editing/engine/short.mjs words video-agent/edits/short-mon-sujet fr

# 3. Découpe des silences + préparation caméra
node .agents/skills/short-editing/engine/short.mjs prepare video-agent/edits/short-mon-sujet

# 4. Vérifier le cadrage sur une planche contact
node .agents/skills/short-editing/engine/short.mjs stills video-agent/edits/short-mon-sujet 0.3 2.5 5.0

# 5. Rendu complet (1080x1920 + audio -14 LUFS + .srt)
node .agents/skills/short-editing/engine/short.mjs all video-agent/edits/short-mon-sujet
```

#### Montage YouTube Long (16:9 — écran + caméra)

```bash
node .agents/skills/youtube-editing/scripts/youtube.mjs init video-agent/edits/youtube-mon-tuto \
  --screen video-agent/takes/ecran.mp4 \
  --camera video-agent/takes/camera.mp4 \
  --auto-sync
```

Consulte `video-agent/guides/guide_youtube_google_vids.md` pour le workflow complet avec Google Vids + smartphone.

---

## Les 14 skills inclus (`.agents/skills/`)

Compatible avec **Antigravity**, **Claude Code**, **Codex** et tout agent lisant `AGENTS.md` :

| Skill | Rôle |
| --- | --- |
| `editing` | Routeur principal pour toute demande vidéo |
| `studio-setup` | Installation du studio, `voice.md` et `style.json` |
| `studio-script` | Scripts viraux hebdomadaires, hooks et passe humanize |
| `short-editing` | Moteur complet Shorts / Reels / TikTok (Node + Chrome + FFmpeg + Whisper) |
| `youtube-editing` | Montage YouTube 16:9 (2 rushs écran + caméra, `--auto-sync`) |
| `broll` | Bibliothèque B-roll indexée et recherchable |
| `steal` | Mesure objective (FFmpeg) et copie d'un style de montage |
| `clips` | Découpage d'une vidéo longue en plusieurs Shorts montés |
| `outliers` | Détection des vidéos virales des concurrents |
| `insta-audit` | Audit de compte Instagram |
| `short-translate` | Doublage multilingue (ElevenLabs optionnel) |
| `vox` | Animation collage papier style documentaire Vox |
| `codex-images` | Génération de miniatures et couvertures |
| `publish` | Kit de publication YouTube, Instagram et TikTok |

---

## Liens & Ressources FasoFlow

- **Répertoire des ressources gratuites** : [fasoflow-ressources.ingenieurdamso.workers.dev](https://fasoflow-ressources.ingenieurdamso.workers.dev/ressources/find)
- **Agence d'automatisation IA FasoFlow** : [Demander un accompagnement](https://fasoflow-ressources.ingenieurdamso.workers.dev/agence)

## Licence & Crédits

Distribué sous licence **MIT** (voir [`LICENSE`](./LICENSE)).
Architecture initiale des skills et du moteur inspirée et adaptée du projet open-source [Melvynx/video-agent-skills](https://github.com/Melvynx/video-agent-skills).
