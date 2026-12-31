#!/bin/sh
# Builds the static site into dist/, ready to publish.
#
# usage: ./build.sh [base_path]
#   base_path  the path the site is served under, such as /objectifs-2027 on GitHub Pages.
#              Leave it out when the site is served from the root of a host.
set -eu
cd "$(dirname "$0")"

mkdir -p target
# The island: the app compiled to WebAssembly, optimized for size.
blood build objectifs.wasm.bw_call -o target/objectifs.wasm \
  --emit cdylib --target wasm32-unknown-unknown --opt z --lto full
# The page around it, plus styles and the blood-web runtime.
blood run --release objectifs.site.main -- dist "${1-}"
