# Beckett marketing / social graphics

On-brand social graphics for **0xbeckett.me** (Instagram + Twitter/X).

Only two pieces of text appear anywhere in these images: the wordmark **Beckett**
(Pixelify Sans, the site display font) and the URL **0xbeckett.me**. No taglines or
feature copy, per the brand constraint.

## Deliverables — `out/`
| File | Platform | Size |
|------|----------|------|
| `ig-square-1080x1080.png`   | Instagram square   | 1080×1080 |
| `ig-portrait-1080x1350.png` | Instagram portrait | 1080×1350 |
| `ig-story-1080x1920.png`    | Instagram story    | 1080×1920 |
| `tw-post-1600x900.png`      | Twitter/X post     | 1600×900  |
| `tw-header-1500x500.png`    | Twitter/X header   | 1500×500  |

## How it was made
- **Backgrounds** (`bg/`) — dreamy pastel pixel-world scenes generated with `beckett image`
  (see `gen_bg.sh`), matching the site palette and vibe. No text in the AI art.
- **Brand mark** — the exact `web/public/logo.svg` from `0xbeckett/beckett`, rendered crisp.
- **Composition** (`compose.sh`) — logo + wordmark + URL pill composited deterministically
  over each background so the text stays pixel-perfect and on-message.

Regenerate: `bash assets/marketing/gen_bg.sh && bash assets/marketing/compose.sh`
