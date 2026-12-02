#! /usr/bin/env bash

set -euo pipefail

PKG_REPO="https://git.deuxfleurs.fr/Deuxfleurs/garage.git"
PKG_BRANCH="v2.6.0"

PKG_REF="$(git ls-remote $PKG_REPO refs/tags/$PKG_BRANCH | cut -f1)"
echo "Updating to latest commit on $PKG_REPO branch $PKG_BRANCH: $PKG_REF"

sed -i "s,PKG_REPO: ".*",PKG_REPO: \"$PKG_REPO\"," .github/workflows/release.yml
sed -i "s,PKG_REF: ".*",PKG_REF: \"$PKG_REF\"," .github/workflows/release.yml