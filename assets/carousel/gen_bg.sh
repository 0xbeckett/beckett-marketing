#!/usr/bin/env bash
# Generate fresh pastel pixel-world backgrounds for the carousel.
# Same palette/DNA as OPS-94, but each a distinct vibe. No text in the AI art.
cd "$(dirname "$0")/../.."
BG=assets/carousel/bg

PAL="Palette: pastel lavender, soft violet, mint green, warm cream, pale cyan, tiny gold glints, gentle deep-indigo outlines. Soft retro 16-bit pixel-art aesthetic, calm and premium, dreamy. No text, no letters, no words, no numbers, no signage, no logos, no watermark, no UI."

gen() { # name size prompt
  local name="$1" size="$2" prompt="$3" i
  for i in 1 2 3; do
    if beckett image "$prompt $PAL" --size "$size" --out "$BG/$name.png" >/dev/null 2>&1 && [ -s "$BG/$name.png" ]; then
      echo "OK $name ($size) try $i"; break
    fi
    echo "retry $name (try $i failed)"; sleep 4
  done
  [ -s "$BG/$name.png" ] || echo "FAIL $name"
}

# Slide 1 - COVER: dreamy open sky, symmetrical, generous empty center for the lockup.
gen cover 1024x1024 "Dreamy pastel pixel-art sky wallpaper, centered and symmetrical, soft rounded pixel clouds framing the edges, a wide open calm gradient sky (cyan to lavender to soft violet) through the whole middle, a few tiny sparkle glints. Lots of empty open sky in the center."

# Slide 2 - MARK spotlight: very minimal soft cloudscape, almost empty, for a single centered mark.
gen mark 1024x1024 "Minimal soft pastel pixel-art cloudscape, very sparse, mostly smooth empty gradient sky from pale cyan at top to soft lavender at bottom, a couple of small soft pixel clouds low in the corners, gentle vignette, extremely calm and open center."

# Slide 4 - SCENE: soft floating-islands landscape, dreamy depth.
gen scene 1024x1024 "Pastel pixel-art dreamscape of soft floating islands with tiny waterfalls and little rounded trees along the lower half, layered soft depth, a few softly glowing isometric stacked-diamond gems floating, wide open pastel sky above with a calm empty upper-center."

# Slide 6 - CLOSER: soft aurora gradient field with a few floating gems, airy and minimal.
gen closer 1024x1024 "Soft dreamy pastel aurora gradient field, smooth vertical wash of mint green through pale cyan into lavender and soft violet, a few small softly glowing isometric stacked-diamond gems drifting, tiny sparkle glints, very airy and minimal with a calm open center."

echo "ALL DONE"
