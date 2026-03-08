#!/bin/bash
# Agent Voice TTS — generate voice from text
# Usage: tts.sh "text" [output.ogg] [voice]
# Requires: edge-tts (pip), ffmpeg

set -e

TEXT="${1:?Usage: tts.sh \"text\" [output.ogg] [voice]}"
OUTPUT="${2:-/tmp/agent-voice-output.ogg}"
VOICE="${3:-en-US-EmmaMultilingualNeural}"
TMP_MP3="${OUTPUT%.ogg}.mp3"

# Find edge-tts — check venv first, then PATH
if [ -f "$HOME/.openclaw/tts-env/bin/edge-tts" ]; then
    EDGE_TTS="$HOME/.openclaw/tts-env/bin/edge-tts"
elif command -v edge-tts &>/dev/null; then
    EDGE_TTS="edge-tts"
else
    echo "ERROR: edge-tts not found. Install: python3 -m venv ~/.openclaw/tts-env && ~/.openclaw/tts-env/bin/pip install edge-tts" >&2
    exit 1
fi

# Check ffmpeg
if ! command -v ffmpeg &>/dev/null; then
    echo "ERROR: ffmpeg not found. Install: brew install ffmpeg" >&2
    exit 1
fi

# Generate TTS
"$EDGE_TTS" --voice "$VOICE" --text "$TEXT" --write-media "$TMP_MP3" 2>/dev/null

# Convert to opus/ogg for Telegram voice
ffmpeg -y -i "$TMP_MP3" -c:a libopus "$OUTPUT" 2>/dev/null

# Cleanup
rm -f "$TMP_MP3"

echo "$OUTPUT"
