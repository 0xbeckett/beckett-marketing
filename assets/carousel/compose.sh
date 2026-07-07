#!/usr/bin/env bash
# Compose the 1080x1080 IG carousel slides.
# Reuses the exact OPS-94 brand parts (isometric gem logo, Pixelify "Beckett"
# wordmark, "0xbeckett.me" pill, soft glow) so this set is one family with the
# first batch. Only text anywhere is "Beckett" and "0xbeckett.me".
set -e
cd "$(dirname "$0")/../.."
P=assets/carousel/parts
BG=assets/carousel/bg
OUT=assets/carousel/out
T=assets/carousel/tmp
mkdir -p "$OUT" "$T"
S=1080  # square edge

dim(){ identify -format "$1" "$2"; }

# fill a background to SxS (center-crop)
crop_bg(){ convert "$1" -resize ${S}x${S}^ -gravity center -extent ${S}x${S} "$2"; }

# logo scaled to width w, with a soft drop shadow for depth
mk_logo(){ # w out
  convert "$P/logo.png" -resize "${1}x" "$T/_l.png"
  convert "$T/_l.png" \( +clone -background black -shadow 52x16+0+14 \) \
    +swap -background none -layers merge +repage "$2"
}

# soft glow disc of width gw centered at (cx,cy) on the piped canvas -> writes $T/_glow.png geometry echoed
place_glow(){ # gw -> sets _GX/_GY when composited by caller; here we just size it
  convert "$P/glow.png" -resize ${1}x${1}! "$T/_glow.png"
}

echo "building slides..."

# ---------------------------------------------------------------------------
# 01 COVER  (hero / bold) : logo + wordmark + pill, centered lockup
# ---------------------------------------------------------------------------
crop_bg "$BG/cover.png" "$T/bg.png"
lw=430; ww=620; pw=470; g1=44; g2=34
mk_logo $lw "$T/logo.png"
convert "$P/wordmark.png" -resize "${ww}x" "$T/word.png"
convert "$P/pill.png"     -resize "${pw}x" "$T/pill.png"
lh=$(dim %h "$T/logo.png"); wh=$(dim %h "$T/word.png"); ph=$(dim %h "$T/pill.png")
total=$((lh+g1+wh+g2+ph)); y0=$(( (S-total)/2 ))
gw=$(( S*9/10 )); place_glow $gw
gx=$(( (S-gw)/2 )); gcy=$(( y0+total/2 )); gy=$(( gcy-gw/2 ))
convert "$T/bg.png" \
  "$T/_glow.png" -geometry +${gx}+${gy} -composite \
  "$T/logo.png" -gravity north -geometry +0+${y0} -composite \
  "$T/word.png" -gravity north -geometry +0+$((y0+lh+g1)) -composite \
  "$T/pill.png" -gravity north -geometry +0+$((y0+lh+g1+wh+g2)) -composite \
  "$OUT/01-cover.png"
echo "  01-cover"

# ---------------------------------------------------------------------------
# 02 MARK  (iconic / minimal) : big logo spotlight + small pill, no wordmark
# ---------------------------------------------------------------------------
crop_bg "$BG/mark.png" "$T/bg.png"
lw=560; pw=380
mk_logo $lw "$T/logo.png"
convert "$P/pill.png" -resize "${pw}x" "$T/pill.png"
lh=$(dim %h "$T/logo.png"); ph=$(dim %h "$T/pill.png")
ly=$(( (S-lh)/2 - 70 ))                 # logo slightly above centre
py=$(( ly+lh+96 ))                      # pill below it
gw=$(( S*72/100 )); place_glow $gw
gx=$(( (S-gw)/2 )); gy=$(( ly+lh/2 - gw/2 ))
convert "$T/bg.png" \
  "$T/_glow.png" -geometry +${gx}+${gy} -composite \
  "$T/logo.png" -gravity north -geometry +0+${ly} -composite \
  "$T/pill.png" -gravity north -geometry +0+${py} -composite \
  "$OUT/02-mark.png"
echo "  02-mark"

# ---------------------------------------------------------------------------
# 03 TYPE  (typographic / bold wordmark) : oversized wordmark + pill, no logo
# ---------------------------------------------------------------------------
crop_bg "$BG/type.png" "$T/bg.png"
ww=860; pw=430; g2=40
convert "$P/wordmark.png" -resize "${ww}x" "$T/word.png"
convert "$P/pill.png"     -resize "${pw}x" "$T/pill.png"
wh=$(dim %h "$T/word.png"); ph=$(dim %h "$T/pill.png")
total=$((wh+g2+ph)); y0=$(( (S-total)/2 ))
gw=$(( S*96/100 )); place_glow $gw
gx=$(( (S-gw)/2 )); gcy=$(( y0+total/2 )); gy=$(( gcy-gw/2 ))
convert "$T/bg.png" \
  "$T/_glow.png" -geometry +${gx}+${gy} -composite \
  "$T/word.png" -gravity north -geometry +0+${y0} -composite \
  "$T/pill.png" -gravity north -geometry +0+$((y0+wh+g2)) -composite \
  "$OUT/03-type.png"
echo "  03-type"

# ---------------------------------------------------------------------------
# 04 SCENE  (dreamy landscape) : lower-third lockup, open sky above
# ---------------------------------------------------------------------------
crop_bg "$BG/scene.png" "$T/bg.png"
lw=300; ww=470; pw=360; g1=30; g2=26
mk_logo $lw "$T/logo.png"
convert "$P/wordmark.png" -resize "${ww}x" "$T/word.png"
convert "$P/pill.png"     -resize "${pw}x" "$T/pill.png"
lh=$(dim %h "$T/logo.png"); wh=$(dim %h "$T/word.png"); ph=$(dim %h "$T/pill.png")
total=$((lh+g1+wh+g2+ph))
y0=$(( S - total - 96 ))                # sit the lockup low, open sky above
gw=$(( S*82/100 )); place_glow $gw
gx=$(( (S-gw)/2 )); gcy=$(( y0+total/2 )); gy=$(( gcy-gw/2 ))
convert "$T/bg.png" \
  "$T/_glow.png" -geometry +${gx}+${gy} -composite \
  "$T/logo.png" -gravity north -geometry +0+${y0} -composite \
  "$T/word.png" -gravity north -geometry +0+$((y0+lh+g1)) -composite \
  "$T/pill.png" -gravity north -geometry +0+$((y0+lh+g1+wh+g2)) -composite \
  "$OUT/04-scene.png"
echo "  04-scene"

# ---------------------------------------------------------------------------
# 05 PLAYFUL  (pattern + card) : soft rounded panel holding wordmark + pill
# ---------------------------------------------------------------------------
crop_bg "$BG/playful.png" "$T/bg.png"
ww=560; pw=420; g2=30
convert "$P/wordmark.png" -resize "${ww}x" "$T/word.png"
convert "$P/pill.png"     -resize "${pw}x" "$T/pill.png"
wh=$(dim %h "$T/word.png"); ph=$(dim %h "$T/pill.png")
padx=90; padyt=84; padyb=84
cw=$(( ww>pw?ww:pw )); cw=$(( cw+padx*2 ))
ch=$(( padyt+wh+g2+ph+padyb ))
# rounded translucent card with a soft shadow
convert -size ${cw}x${ch} xc:none \
  -fill 'rgba(255,255,255,0.80)' -draw "roundrectangle 0,0 $((cw-1)),$((ch-1)) 56,56" "$T/card.png"
convert "$T/card.png" \( +clone -background black -shadow 40x24+0+12 \) \
  +swap -background none -layers merge +repage "$T/card_sh.png"
csh=$(dim %h "$T/card_sh.png"); csw=$(dim %w "$T/card_sh.png")
cx=$(( (S-csw)/2 )); cy=$(( (S-csh)/2 ))
# text offsets inside the (shadowed) card
inx=$(( (csw-cw)/2 )); iny=$(( (csh-ch)/2 ))
wy=$(( cy+iny+padyt )); py=$(( wy+wh+g2 ))
convert "$T/bg.png" \
  "$T/card_sh.png" -geometry +${cx}+${cy} -composite \
  "$T/word.png" -gravity north -geometry +0+${wy} -composite \
  "$T/pill.png" -gravity north -geometry +0+${py} -composite \
  "$OUT/05-playful.png"
echo "  05-playful"

# ---------------------------------------------------------------------------
# 06 CLOSER  (CTA) : small wordmark up top of lockup, URL pill is the hero
# ---------------------------------------------------------------------------
crop_bg "$BG/closer.png" "$T/bg.png"
ww=430; pw=620; g2=52
convert "$P/wordmark.png" -resize "${ww}x" "$T/word.png"
convert "$P/pill.png"     -resize "${pw}x" "$T/pill.png"
wh=$(dim %h "$T/word.png"); ph=$(dim %h "$T/pill.png")
total=$((wh+g2+ph)); y0=$(( (S-total)/2 ))
gw=$(( S*90/100 )); place_glow $gw
gx=$(( (S-gw)/2 )); gcy=$(( y0+total/2 )); gy=$(( gcy-gw/2 ))
convert "$T/bg.png" \
  "$T/_glow.png" -geometry +${gx}+${gy} -composite \
  "$T/word.png" -gravity north -geometry +0+${y0} -composite \
  "$T/pill.png" -gravity north -geometry +0+$((y0+wh+g2)) -composite \
  "$OUT/06-closer.png"
echo "  06-closer"

echo "DONE"; for f in "$OUT"/*.png; do echo "  $(basename "$f") $(dim %wx%h "$f")"; done
