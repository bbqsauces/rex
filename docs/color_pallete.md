# R.E.X. Retro Theme: Color Palette

> Hex values were sampled from a screenshot and converted from its display color profile to sRGB. Check them against the theme source before treating them as exact. Token names are suggestions.

## Colors

| Name | Token | Hex | Used for |
|---|---|---|---|
| Dark Brown | `--rex-ink` | `#3A2814` | Borders, dark text, button shadows |
| Saddle Brown | `--rex-brown` | `#7A4A22` | Header, footer, Query and Symbols tabs, History button, panel shadows |
| Olive | `--rex-olive` | `#656347` | Mascot block, Result tab and shadow, placeholder text |
| Tan | `--rex-tan` | `#C7A86B` | Action bar, symbol keypad, Guide button |
| Butter | `--rex-butter` | `#F8E7AA` | Main workspace background |
| Parchment | `--rex-parchment` | `#FBF4D4` | Query editor and result panels |
| Pale Yellow | `--rex-cream` | `#FFFDB1` | Title, symbol keys, light buttons, text on dark fills |
| Retro Red | `--rex-red` | `#FF2F04` | Execute Query button |
| Mint | `--rex-mint` | `#6FC9A1` | Save Result button |

## CSS variables

```css
:root {
  --rex-ink: #3A2814;
  --rex-brown: #7A4A22;
  --rex-olive: #656347;
  --rex-tan: #C7A86B;
  --rex-butter: #F8E7AA;
  --rex-parchment: #FBF4D4;
  --rex-cream: #FFFDB1;
  --rex-red: #FF2F04;
  --rex-mint: #6FC9A1;
}
```

## Text pairings

WCAG AA asks for 4.5:1 for normal text and 3:1 for large text.

| Text | Background | Contrast | AA |
|---|---|---|---|
| Dark Brown | Pale Yellow | 13.4:1 | Pass |
| Dark Brown | Parchment | 12.7:1 | Pass |
| Dark Brown | Mint | 7.1:1 | Pass |
| Pale Yellow | Saddle Brown | 7.0:1 | Pass |
| Dark Brown | Tan | 6.2:1 | Pass |
| Pale Yellow | Olive | 5.8:1 | Pass |
| Olive | Parchment | 5.5:1 | Pass |
| Pale Yellow | Retro Red | 3.5:1 | Large text only |

## Usage rules

- Outline panels and buttons in Dark Brown.
- Use solid, offset drop shadows with no blur.
- Reserve Retro Red for the primary action.
- Keep corners square.

## Not covered

The table sidebar and the Retro/Plain toggle use neutral whites, grays and navy in the screenshot, so they are left out of this palette.