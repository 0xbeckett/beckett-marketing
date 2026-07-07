#!/usr/bin/env bash
# Composite exact brand logo + wordmark + URL pill over AI backgrounds.
set -e
cd "$(dirname "$0")/../.."
P=assets/marketing/parts
BG=assets/marketing/bg
OUT=assets/marketing/out
T=assets/marketing/tmp
mkdir -p "$OUT" "$T"

dim(){ identify -format "$1" "$2"; }

# scale a part to a target WIDTH, echo path of scaled png
scale_w(){ # src target_w out
  convert "$1" -resize "$2"x "$3"; echo "$3"
}

# soft drop shadow for the logo (depth)
mk_logo(){ # target_w out
  local w="$1" out="$2"
  convert "$P/logo.png" -resize "${w}x" "$T/_l.png"
  convert "$T/_l.png" \( +clone -background black -shadow 55x18+0+16 \) \
    +swap -background none -layers merge +repage "$out"
}

# Build a centered vertical lockup onto a background crop.
# args: bgsrc W H logo_w word_w pill_w gap1 gap2 yshift outname
vstack(){
  local bg="$1" W="$2" H="$3" lw="$4" ww="$5" pw="$6" g1="$7" g2="$8" ysh="$9" name="${10}"
  convert "$bg" -resize ${W}x${H}^ -gravity center -extent ${W}x${H} "$T/bgc.png"
  mk_logo "$lw" "$T/logo.png"
  convert "$P/wordmark.png" -resize "${ww}x" "$T/word.png"
  convert "$P/pill.png"     -resize "${pw}x" "$T/pill.png"
  local lh wh ph; lh=$(dim %h "$T/logo.png"); wh=$(dim %h "$T/word.png"); ph=$(dim %h "$T/pill.png")
  local total=$((lh+g1+wh+g2+ph))
  local y0=$(( (H-total)/2 + ysh ))
  local lx=$(( (W-lw)/2 )); local ly=$y0
  local wx=$(( (W-ww)/2 )); local wy=$(( y0+lh+g1 ))
  local px=$(( (W-pw)/2 )); local py=$(( y0+lh+g1+wh+g2 ))
  # soft glow behind lockup centered on lockup middle
  local gcy=$(( y0 + total/2 )); local gw=$(( W*9/10 ))
  convert "$P/glow.png" -resize ${gw}x${gw}! "$T/glow.png"
  local gx=$(( (W-gw)/2 )); local gy=$(( gcy - gw/2 ))
  convert "$T/bgc.png" \
    "$T/glow.png" -geometry +${gx}+${gy} -compose over -composite \
    "$T/logo.png" -geometry +${lx}+${ly} -composite \
    "$T/word.png" -geometry +${wx}+${wy} -composite \
    "$T/pill.png" -geometry +${px}+${py} -composite \
    "$OUT/$name"
  echo "wrote $OUT/$name ($(dim %wx%h "$OUT/$name"))"
}

# Horizontal lockup for the wide/short header. logo left of wordmark, pill under wordmark.
hstack(){
  local bg="$1" W="$2" H="$3" lw="$4" ww="$5" pw="$6" name="$7"
  convert "$bg" -resize ${W}x${H}^ -gravity center -extent ${W}x${H} "$T/bgc.png"
  mk_logo "$lw" "$T/logo.png"
  convert "$P/wordmark.png" -resize "${ww}x" "$T/word.png"
  convert "$P/pill.png"     -resize "${pw}x" "$T/pill.png"
  local lh wh ph; lh=$(dim %h "$T/logo.png"); wh=$(dim %h "$T/word.png"); ph=$(dim %h "$T/pill.png")
  local gap=40 rgap=28
  # right column = wordmark stacked over pill
  local rcw=$ww; [ $pw -gt $ww ] && rcw=$pw
  local rch=$(( wh+rgap+ph ))
  local blockw=$(( lw+gap+rcw ))
  local x0=$(( (W-blockw)/2 ))
  local lx=$x0; local ly=$(( (H-lh)/2 ))
  local rcx=$(( x0+lw+gap )); local rcy=$(( (H-rch)/2 ))
  local wx=$(( rcx + (rcw-ww)/2 )); local wy=$rcy
  local px=$(( rcx + (rcw-pw)/2 )); local py=$(( rcy+wh+rgap ))
  # subtle wide glow behind whole block
  local gw=$(( blockw*13/10 )); local gh=$(( H*12/10 ))
  convert "$P/glow.png" -resize ${gw}x${gh}! "$T/glow.png"
  local gx=$(( (W-gw)/2 )); local gy=$(( (H-gh)/2 ))
  convert "$T/bgc.png" \
    "$T/glow.png" -geometry +${gx}+${gy} -composite \
    "$T/logo.png" -geometry +${lx}+${ly} -composite \
    "$T/word.png" -geometry +${wx}+${wy} -composite \
    "$T/pill.png" -geometry +${px}+${py} -composite \
    "$OUT/$name"
  echo "wrote $OUT/$name ($(dim %wx%h "$OUT/$name"))"
}

# ---- deliverables ----
vstack "$BG/square.png"   1080 1080  470 640 470  46 34   0  ig-square-1080x1080.png
vstack "$BG/portrait.png" 1080 1350  500 660 480  54 38   0  ig-portrait-1080x1350.png
vstack "$BG/story.png"    1080 1920  520 680 500  64 44   0  ig-story-1080x1920.png
hstack "$BG/wide.png"     1600 900   430 560 430      tw-post-1600x900.png
hstack "$BG/header.png"   1500 500   300 360 300      tw-header-1500x500.png
echo DONE
