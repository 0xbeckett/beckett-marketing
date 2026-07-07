# Beckett — social carousel (0xbeckett.me)

A cohesive **Instagram / Twitter carousel** for **0xbeckett.me**: six 1080×1080
slides meant to be swiped through as one post. Each slide has its own vibe, but
they all read as one family — same brand system as the OPS-94 marketing batch
(same isometric gem logo, same Pixelify **Beckett** wordmark, same
**0xbeckett.me** pill, same pastel cyan → lavender → violet palette).

Per the brand constraint, the only text anywhere in these images is the wordmark
**Beckett** and the URL **0xbeckett.me**. No taglines, captions, or body copy.

## Slides — `out/` (post in this order)
| File | Vibe |
|------|------|
| `01-cover.png`   | **Bold hero** — full lockup (logo + wordmark + URL) over a dreamy pastel sky |
| `02-mark.png`    | **Iconic / minimal** — the gem logo alone, spotlit, tiny URL |
| `03-type.png`    | **Typographic** — oversized wordmark on a soft gradient |
| `04-scene.png`   | **Dreamy landscape** — floating pixel islands, lockup low with open sky |
| `05-playful.png` | **Playful pattern** — tiled gem motif behind a soft card |
| `06-closer.png`  | **CTA closer** — small wordmark, the **0xbeckett.me** URL as the hero, aurora field |

Every slide is exactly **1080×1080 PNG**.

## How it was made
- **Brand parts** (`parts/`) — copied verbatim from the OPS-94 batch: the exact
  `web/public` logo mark, the Pixelify Sans **Beckett** wordmark, the
  **0xbeckett.me** pill, and the soft glow. Reused so the two sets are pixel-identical
  in their branding.
- **Backgrounds** (`bg/`) — four dreamy pastel pixel-world scenes generated with
  `beckett image` (`gen_bg.sh`), each a different vibe, all on the same palette; plus
  two deterministic ImageMagick backgrounds (`type`, `playful`) from `mk_procedural_bg.sh`.
  No text in any background.
- **Composition** (`compose.sh`) — logo + wordmark + URL composited deterministically
  over each background so the text stays pixel-perfect and on-message.

Regenerate:
```bash
bash assets/carousel/gen_bg.sh            # AI backgrounds (cover, mark, scene, closer)
bash assets/carousel/mk_procedural_bg.sh  # gradient + pattern backgrounds (type, playful)
bash assets/carousel/compose.sh           # -> out/*.png
```
