# FasoFlow Video Studio — Règles Agent

Ce dépôt contient **FasoFlow Video Studio**, un studio complet de montage vidéo automatisé (Shorts, Reels, TikTok et YouTube) par **L'Ingénieur Damso / FasoFlow** (basé sur le workflow open-source `video-agent-skills`).

## Règles de routage

- Pour toute demande liée à la vidéo (script, montage, sous-titres, B-roll, copier un style, découper une vidéo longue, traduire, animer une photo, publier), charge d'abord `.agents/skills/editing/SKILL.md` ou directement le skill ciblé dans `.agents/skills/<skill>/SKILL.md`.
- Ne jamais inventer un montage ad-hoc : toujours suivre les règles du skill correspondant (`short-editing`, `youtube-editing`, `studio-script`, `steal`, `broll`, `clips`, etc.) et lire ses `references/` avant d'écrire un `spec.js`.
- Parler dans la langue du créateur (définie dans `video-agent/styles/fasoflow-orange/style.json` -> `creator.lang` ou `video-agent/voice.md`, par défaut français).

## Architecture du studio

- Skills installés : `.agents/skills/`
  - `editing` (routeur principal)
  - `studio-setup` (outils, moteur, `voice.md`, `style.json`)
  - `studio-script` (scripts hebdomadaires, hooks, recherche virale, humanize)
  - `short-editing` (montage complet 9:16, 1:1, 16:9 avec moteur Node + Chrome + FFmpeg + whisper.cpp)
  - `youtube-editing` (montage YouTube 16:9 à partir de 2 rushs écran + caméra, avec `--auto-sync`)
  - `broll` (bibliothèque B-roll indexée et searchable)
  - `steal` (mesure et copie du style de montage d'un autre créateur)
  - `clips` (découpage d'une vidéo longue en plusieurs shorts montés)
  - `outliers` (analyse des vidéos virales des concurrents)
  - `insta-audit` (audit Instagram)
  - `short-translate` (doublage multilingue via ElevenLabs)
  - `vox` (animation collage papier style Vox)
  - `codex-images` (miniatures et couvertures)
  - `publish` (publication YouTube, Instagram, TikTok)
- Dossier de production : `video-agent/`
  - `voice.md` : voix, niche, ton, preuves, CTA du créateur (créé depuis `voice.example.md`)
  - `style.json` + `styles/fasoflow-orange/style.json` : charte visuelle FasoFlow Orange (`#F0640A`)
  - `takes/` : rushs bruts (téléphone, caméra, webcam, écran)
  - `scripts/` : scripts hebdomadaires
  - `edits/` : projets montés (`short-<slug>/`, `youtube-<slug>/`)
  - `broll/` : bibliothèque B-roll
  - `.env` : clés API optionnelles (`ELEVENLABS_API_KEY`), jamais commitées

## Commandes clés du moteur

- Vérifier le moteur : `node .agents/skills/short-editing/engine/setup.mjs --check`
- Short editing : `node .agents/skills/short-editing/engine/short.mjs <init|words|prepare|stills|capture|render|audio|final|all> video-agent/edits/short-<slug>`
- YouTube editing : `node .agents/skills/youtube-editing/scripts/youtube.mjs <init|words|plan|find|render> video-agent/edits/youtube-<slug>`
