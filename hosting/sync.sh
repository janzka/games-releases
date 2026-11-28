#!/bin/sh
# Every EVERY seconds: fetches site/ from the repo (the list page, games.json and each game's
# latest.json), and for each game whose newest web build changed, downloads its zip from the
# release and swaps it in at /srv/site/<game>/. A game's latest.json is written after its build,
# so it never names a version that isn't there yet. Old builds are removed after the swap.
set -u
ROOT=/srv/site
RAW="https://raw.githubusercontent.com/$REPO/$BRANCH/site"
DL="https://github.com/$REPO/releases/download"

fetch() { curl -fsSL --retry 3 -o "$2" "$1?t=$(date +%s)"; }

sync_once() {
  work=$(mktemp -d) || return
  fetch "$RAW/games.json" "$work/games.json" || { rm -rf "$work"; return; }
  fetch "$RAW/index.html" "$work/index.html" || { rm -rf "$work"; return; }
  for game in $(jq -r '.[]' "$work/games.json"); do
    case "$game" in *[!a-z0-9-]*|"") continue ;; esac
    fetch "$RAW/$game/latest.json" "$work/$game.json" || continue
    zip=$(jq -r '.files.web.zip // empty' "$work/$game.json")
    tag=$(jq -r '.tag' "$work/$game.json")
    dir="$ROOT/$game"
    mkdir -p "$dir"
    if [ -n "$zip" ] && [ "$(cat "$dir/.web" 2>/dev/null)" != "$tag/$zip" ]; then
      echo "$game: $tag"
      if curl -fsSL --retry 3 -o "$work/web.zip" "$DL/$tag/$zip" && unzip -q -o "$work/web.zip" -d "$work/$game"; then
        cp "$work/$game.json" "$work/$game/latest.json"
        echo "$tag/$zip" > "$work/$game/.web"
        rm -rf "$dir.old"
        mv "$dir" "$dir.old" && mv "$work/$game" "$dir" && rm -rf "$dir.old"
      else
        echo "$game: download of $zip failed, trying again next time"
      fi
      rm -f "$work/web.zip"
    else
      cp "$work/$game.json" "$dir/latest.json"
    fi
  done
  cp "$work/games.json" "$ROOT/games.json"
  cp "$work/index.html" "$ROOT/index.html"
  rm -rf "$work"
}

mkdir -p "$ROOT"
while true; do
  sync_once
  sleep "${EVERY:-120}"
done
