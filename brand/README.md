# Open World Laws brand kit

The mark is a world made of cells, the project's unit of work (one topic in one jurisdiction). The cells under an exponential curve are lit; the rest are still to do.

## Files

| File | Use |
| --- | --- |
| `logo.svg`, `logo-dark.svg` | Mark and name on one line, for light and dark pages |
| `logo-stacked.svg`, `logo-stacked-dark.svg` | Mark above the name |
| `mark.svg`, `mark-dark.svg` | Mark alone, transparent, for light and dark pages |
| `mark-tile.svg` | Mark on its dark rounded tile, for any background |
| `mark-mono-ink.svg`, `mark-mono-white.svg` | One-colour mark |
| `wordmark.svg`, `wordmark-dark.svg` | The name alone |
| `favicon.svg`, `favicon.ico` | Browser tab icon (the `.ico` holds 16, 32 and 48 px) |
| `apple-touch-icon.png` | 180 px home-screen icon |
| `icon-192.png`, `icon-512.png`, `icon.svg` | App icons, mark kept inside the maskable safe zone |
| `site.webmanifest` | Web app manifest that points at the two app icons |
| `social-card.png`, `social-card.svg` | 1280 x 640 link preview and GitHub social preview |

All SVGs are plain vectors with no live text: the name is outlined.

## Colours

| Name | Hex | Use |
| --- | --- | --- |
| Space | `#0B0A12` | Tile and dark pages, text on light |
| Cream | `#F6EFE2` | Text on dark |
| Violet | `#7A35D6` | Start of the lit gradient |
| Magenta | `#E0409F` | Middle of the lit gradient |
| Orange | `#FF7A59` | Upper part of the lit gradient |
| Gold | `#FFD08A` | End of the lit gradient on dark |
| Unlit | `#4A4368` on dark, `#B3ABCF` on light | Cells still to do |

The lit cells take one gradient that runs from violet at the lower left to gold at the upper right. On light pages it stops at orange.

## Type

The name is set in Instrument Serif (SIL Open Font License 1.1).

## Page head

```html
<link rel="icon" href="/favicon.ico" sizes="48x48">
<link rel="icon" href="/favicon.svg" type="image/svg+xml">
<link rel="apple-touch-icon" href="/apple-touch-icon.png">
<link rel="manifest" href="/site.webmanifest">
<meta name="theme-color" content="#0B0A12">
```

## Rules of thumb

- The full mark has 11 cells across. Below 48 px use the favicon files, which have 5 or 7 larger cells across so they stay readable.
- Do not recolour the gradient, change which cells are lit, or add an outline around the world.
- On photos or busy backgrounds use `mark-tile.svg` or a one-colour mark.
