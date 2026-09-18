#!/usr/bin/env bash
set -x
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
source "${SCRIPT_DIR}/config.sh"

PANDOC_VERSION="${PANDOC_VERSION:-3.11}"
PANDOC_VERSION="${PANDOC_VERSION#v}"
PANDOC_ARCHIVE="pandoc-${PANDOC_VERSION}-linux-arm64.tar.gz"

echo "Installing pinned Pandoc ${PANDOC_VERSION} for user ${REMOTE_USER}..."

ssh "${REMOTE_USER}@${REMOTE_HOST}" "mkdir -p ~/.bin && cd /tmp && curl --fail --location --retry 3 \"https://github.com/jgm/pandoc/releases/download/v${PANDOC_VERSION}/${PANDOC_ARCHIVE}\" -o pandoc.tar.gz && tar -xzf pandoc.tar.gz && install -m 0755 pandoc-${PANDOC_VERSION}/bin/pandoc ~/.bin/pandoc && rm -rf /tmp/pandoc.tar.gz /tmp/pandoc-${PANDOC_VERSION}"

echo "Adding ~/.bin to PATH..."
ssh "${REMOTE_USER}@${REMOTE_HOST}" "grep -qxF 'export PATH=\"\$HOME/.bin:\$PATH\"' ~/.bashrc 2>/dev/null || echo 'export PATH=\"\$HOME/.bin:\$PATH\"' >> ~/.bashrc"

echo "Pandoc ${PANDOC_VERSION} installed successfully."

ssh "${REMOTE_USER}@${REMOTE_HOST}" "PATH=\$HOME/.bin:\$PATH pandoc --version | awk 'NR == 1 { print; exit }'"
