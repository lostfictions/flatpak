#!/usr/bin/env bash
set -euo pipefail

# need a statically-linked bsdunzip to use source type: archive
# on ubuntu 22.04: https://github.com/flatpak/flatpak-builder/issues/734
PATH="$(pwd)/libarchive-tools:$PATH" flatpak-builder \
  --force-clean \
  --install-deps-from=flathub \
  --repo=flatpak-build-tmp-repo \
  --user \
  --install \
  flatpak-build-tmp \
  "$1"
