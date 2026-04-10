#!/usr/bin/env bash
set -euo pipefail

VERSION="${VERSION:-latest}"
REPO="aaif-goose/goose"

ARCH="$(uname -m)"
case "${ARCH}" in
    x86_64)  ASSET="goose-x86_64-unknown-linux-gnu.tar.bz2" ;;
    aarch64) ASSET="goose-aarch64-unknown-linux-gnu.tar.bz2" ;;
    *)       echo "Unsupported architecture: ${ARCH}" >&2; exit 1 ;;
esac

if [[ "${VERSION}" == "latest" ]]; then
    URL="https://github.com/${REPO}/releases/latest/download/${ASSET}"
else
    URL="https://github.com/${REPO}/releases/download/v${VERSION}/${ASSET}"
fi

TMPDIR="$(mktemp -d)"
trap 'rm -rf "${TMPDIR}"' EXIT

echo "Downloading goose-cli v${VERSION} from ${URL}..."
curl -fsSL "${URL}" -o "${TMPDIR}/${ASSET}"
tar -xjf "${TMPDIR}/${ASSET}" -C "${TMPDIR}"
install -m 0755 "${TMPDIR}/goose" /usr/local/bin/goose

goose info

