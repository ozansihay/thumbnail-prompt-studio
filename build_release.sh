#!/usr/bin/env bash
# Claude ve Gemini uygulamasına yüklenecek skill zip'ini üretir.
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p dist
rm -f dist/thumbnail-prompt-studio-ozan-sihay.zip
(cd skills && zip -r -X ../dist/thumbnail-prompt-studio-ozan-sihay.zip thumbnail-prompt-studio-ozan-sihay -x '*/__pycache__/*' '*.DS_Store')
echo "dist/thumbnail-prompt-studio-ozan-sihay.zip"
