#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
K=$(realpath "$1")
rm -rf build/src
mkdir -p build
bash "$K/htest/setup.sh" > /dev/null
cp -r "$K/build/src" build/src
patch -s -p1 -d build < patch/smp.patch
cp hwsrc/*.v build/src/
echo "build/src：$(find build/src -name '*.v' -o -name '*.sv' | wc -l) 个源文件"
