cd "$(dirname "$0")/../.."
BG=assets/marketing/bg
COMMON="dreamy pastel pixel-art world, soft retro 16-bit aesthetic, calm and premium. Gentle rounded pixel clouds, soft floating islands, distant pastel hills, a few softly glowing isometric stacked-diamond gems. Soft vertical gradient sky from cyan through lavender to soft violet. Palette: pastel lavender, soft violet, mint green, warm cream, tiny gold glints, gentle deep-indigo outlines. Airy, minimal, lots of soft open sky in the center. No text, no letters, no words, no numbers, no signage, no logos, no watermark."

gen() { # name size prompt
  local name="$1" size="$2" prompt="$3" i
  for i in 1 2 3; do
    if beckett image "$prompt $COMMON" --size "$size" --out "$BG/$name.png" >/dev/null 2>&1 && [ -s "$BG/$name.png" ]; then
      echo "OK $name ($size) try $i"; return 0
    fi
    echo "retry $name (try $i failed)"; sleep 3
  done
  echo "FAIL $name"; return 1
}

gen square   1024x1024 "Centered symmetrical wallpaper with generous empty sky in the middle."
gen portrait 1024x1536 "Vertical wallpaper, soft island landscape across the bottom third, wide open pastel sky above with an empty calm center."
gen story    1024x1536 "Tall vertical dreamscape, layered floating islands with soft depth, calm open sky through the vertical center."
gen wide     1536x1024 "Wide panoramic pastel horizon, gentle rolling islands to the sides, open airy sky, empty calm center."
gen header   1536x1024 "Ultra-wide gentle panoramic skyline of soft floating islands and clouds along a low horizon band, expansive calm pastel sky, minimal."
echo "ALL DONE"
