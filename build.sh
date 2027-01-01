#!/usr/bin/env bash
# Makes the site, from site/ to public/: ./build.sh
# carla-ui comes from GitHub, to target/. To use another one, such as the one that you are changing: CARLA_UI=<its folder> ./build.sh
set -euo pipefail
cd "$(dirname "$0")"
rm -rf target/carla-ui; mkdir -p target
git clone -q --depth 1 "${CARLA_UI:+file://}${CARLA_UI:-https://github.com/devlucasfs/carla-ui.git}" target/carla-ui
# the site is built inside of it, where its imports point to
rm -rf target/carla-ui/example/site; cp -r site target/carla-ui/example/site
target/carla-ui/example/site/check.py
rm -rf public; mkdir public
target/carla-ui/example/site/build.sh "$PWD/public"
