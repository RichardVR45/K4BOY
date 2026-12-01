#!/bin/sh
# SPDX-License-Identifier: GPL-2.0-or-later
# Rebuild every generated file from source, then run the checks.
#
#   bin/k4boy-core   patched gnuboy, from upstream/   (tools/build_core.py)
#   bin/keywait      button reader                    (tools/build_keywait.py)
#   assets/intro.gb  boot-logo ROM                    (tools/mkintro.py)
#
# Needs Python 3. gcc is optional (it enables the intro-ROM check).

set -e
cd "$(dirname "$0")"

work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT
tar -xzf upstream/gnuboy-1.0.3.kindle.tar.gz -C "$work" fbgnuboy

mkdir -p bin assets
python3 tools/build_core.py "$work/fbgnuboy" bin/k4boy-core
python3 tools/build_keywait.py "$work/fbgnuboy" bin/keywait
python3 tools/mkintro.py assets/intro.gb
chmod +x bin/k4boy-core bin/keywait bin/k4boy.sh

python3 tools/verify.py
sh tests/menu_test.sh
