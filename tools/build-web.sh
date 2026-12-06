#!/bin/sh
# Builds web.css: the theme for the AIOStreams web app on a computer (html[data-host=browser]). It is aiostreams.css with the desktop app's
# host swapped for the browser's, plus web-extra.css. The account Custom CSS loads it only on mouse-driven screens at least 1024px wide:
#   @import url("https://iamslokker.github.io/aiostreams-css/web.css") (pointer: fine) and (min-width: 1024px);
# Do not edit web.css by hand; it is rebuilt by the GitHub Action on every push.
set -e
cd "$(dirname "$0")/.."
{
  printf '/* GENERATED from aiostreams.css by tools/build-web.sh - do not edit. Web app on a computer only. */\n'
  sed 's/data-host=desktop/data-host=browser/g' aiostreams.css
  printf '\n'
  cat web-extra.css
} > web.css
