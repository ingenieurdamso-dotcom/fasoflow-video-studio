#!/usr/bin/env bash
set -euo pipefail

echo "=== FasoFlow Video Studio — Installation ==="

if ! command -v node >/dev/null 2>&1; then
  echo "Erreur : Node.js 20+ est requis (https://nodejs.org)"
  exit 1
fi

if ! command -v ffmpeg >/dev/null 2>&1; then
  echo "Erreur : FFmpeg est requis."
  echo "  Linux  : sudo apt-get update && sudo apt-get install -y ffmpeg yt-dlp"
  echo "  macOS  : brew install ffmpeg yt-dlp"
  echo "  Windows: winget install Gyan.FFmpeg"
  exit 1
fi

if [ ! -f "video-agent/voice.md" ] && [ -f "video-agent/voice.example.md" ]; then
  cp video-agent/voice.example.md video-agent/voice.md
  echo "Créé : video-agent/voice.md (personnalise-le avec ta niche et ton ton)."
fi

if [ ! -f "video-agent/.env" ] && [ -f "video-agent/.env.example" ]; then
  cp video-agent/.env.example video-agent/.env
fi

echo ""
echo "Installation du moteur de rendu (Playwright, Whisper, musiques et icônes)..."
node .agents/skills/short-editing/engine/setup.mjs

echo ""
echo "Vérification finale :"
node .agents/skills/short-editing/engine/setup.mjs --check
echo "FasoFlow Video Studio est prêt."
