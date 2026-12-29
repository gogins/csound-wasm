#!/usr/bin/env bash
set -euo pipefail

version="${CSOUND_WEB_ASSEMBLY_VERSION:-4.0.0-beta}"
archive="csound-ac-wasm-${version}.zip"

cmake --build build-wasm --target package_wasm

unzip -v "${archive}"
