#!/usr/bin/env bash
# Build the two procedural (non-AI) backgrounds so the set is robust and
# deterministic: a soft pastel gradient (type slide) and a playful gem-tile
# pattern (playful slide). Same palette as the AI backgrounds.
set -e
cd "$(dirname "$0")/../.."
BG=assets/carousel/bg
P=assets/carousel/parts
T=assets/carousel/tmp
mkdir -p "$BG" "$T"

# --- TYPE bg: smooth multi-stop pastel vertical gradient (cyan -> lavender -> violet) ---
convert \
  \( -size 1080x270 gradient:'#A6E5F3-#BBD4F2' \) \
  \( -size 1080x270 gradient:'#BBD4F2-#CBC0F3' \) \
  \( -size 1080x270 gradient:'#CBC0F3-#CDB6F0' \) \
  \( -size 1080x270 gradient:'#CDB6F0-#C0A0EC' \) \
  -append -blur 0x28 "$T/grad.png"
# subtle soft vignette + faint sparkle grain for texture
convert "$T/grad.png" \
  \( -size 1080x1080 radial-gradient:'rgba(255,255,255,0.16)-rgba(40,30,70,0.10)' \) \
  -compose over -define compose:args=1 -composite \
  "$BG/type.png"
echo "wrote $BG/type.png"

# --- PLAYFUL bg: bright pastel gradient + tiled soft gem pattern (uses the brand logo mark) ---
# bright, airy base gradient (lighter than the others so it reads playful)
convert \
  \( -size 1080x540 gradient:'#CFEFF7-#E0D6F8' \) \
  \( -size 1080x540 gradient:'#E0D6F8-#D6BEF3' \) \
  -append -blur 0x24 "$T/pbase.png"
# tiled sheets via duplicate/append (preserves alpha; the tile: coder does not).
# main gem layer: PRE-FADED cell, 4x4 grid of 300px cells -> 1200, cropped to 1080.
convert "$P/logo.png" -resize 150x150 -background none -gravity center -extent 300x300 \
  -channel A -evaluate multiply 0.34 +channel PNG32:"$T/cell.png"
convert "$T/cell.png" -duplicate 3 +append PNG32:"$T/row.png"
convert "$T/row.png"  -duplicate 3 -append -background none -gravity center -extent 1080x1080 PNG32:"$T/tiles.png"
# offset a second, smaller sparkle layer for depth
convert "$P/logo.png" -resize 80x80 -background none -gravity center -extent 300x300 \
  -channel A -evaluate multiply 0.18 +channel PNG32:"$T/cell2.png"
convert "$T/cell2.png" -duplicate 3 +append PNG32:"$T/row2.png"
convert "$T/row2.png"  -duplicate 3 -append -roll +150+150 -background none -gravity center -extent 1080x1080 PNG32:"$T/tiles2.png"
convert "$T/pbase.png" \
  "$T/tiles.png"  -compose over -composite \
  "$T/tiles2.png" -compose over -composite \
  -modulate 104,112,100 \
  "$BG/playful.png"
echo "wrote $BG/playful.png"
