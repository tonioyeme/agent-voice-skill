#!/bin/bash
# One-time setup for agent-voice skill
# Creates venv and installs edge-tts

set -e

VENV_DIR="${1:-$HOME/.openclaw/tts-env}"

echo "Setting up agent-voice TTS..."

# Create venv if needed
if [ ! -d "$VENV_DIR" ]; then
    echo "Creating Python venv at $VENV_DIR..."
    python3 -m venv "$VENV_DIR"
fi

# Install edge-tts
echo "Installing edge-tts..."
"$VENV_DIR/bin/pip" install -q edge-tts

# Check ffmpeg
if ! command -v ffmpeg &>/dev/null; then
    echo "WARNING: ffmpeg not found. Install it:"
    echo "  macOS:  brew install ffmpeg"
    echo "  Ubuntu: sudo apt install ffmpeg"
    echo "  Arch:   sudo pacman -S ffmpeg"
else
    echo "✅ ffmpeg found"
fi

echo "✅ Setup complete. edge-tts installed at $VENV_DIR/bin/edge-tts"
echo ""
echo "Available Chinese voices:"
"$VENV_DIR/bin/edge-tts" --list-voices 2>/dev/null | grep "zh-CN\|Multilingual"
