#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

# OpenXR 1.1.57, as recorded by the DolphinXR v0.6.5 merge. No local patches: CMakeLists.txt
# builds the loader with -fexceptions.
OPENXR_COMMIT="5d33a1f05d8e6a9a34d49c35048a9fb421ca74fb"

FMT_TAG="12.0.0"

# Submodules we fix manually (recorded commit missing upstream or not needed on Linux).
git config submodule.Externals/OpenXR.update none
git config submodule.Externals/fmt/fmt.update none
git config submodule.Externals/Qt.update none
git config submodule.Externals/FFmpeg-bin.update none

# Initialize everything else.
echo "Initializing submodules..."
git submodule update --init --recursive

# Pin fmt.
echo "Fixing fmt submodule to $FMT_TAG..."
cd Externals/fmt/fmt
git fetch --tags origin
git checkout -f "$FMT_TAG"
cd ../../..

echo "Fixing OpenXR submodule to $OPENXR_COMMIT..."
cd Externals/OpenXR
git checkout -f "$OPENXR_COMMIT"
cd ../..

echo ""
echo "Submodule summary:"
git submodule status | head -50
