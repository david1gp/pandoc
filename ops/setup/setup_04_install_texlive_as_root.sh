#!/usr/bin/env bash
set -x
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "${SCRIPT_DIR}/config.sh"

echo "Installing texlive, Poppler, OCRmyPDF, and Tesseract..."

ssh "root@${REMOTE_HOST}" "apt-get update && DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends texlive poppler-utils ocrmypdf tesseract-ocr tesseract-ocr-eng"

echo "Texlive, Poppler, OCRmyPDF, and Tesseract installed successfully."
ssh "root@${REMOTE_HOST}" "command -v pdftotext && command -v ocrmypdf && command -v tesseract"
