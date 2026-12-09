# R.E.X. Theme Toggle

A two-button switch in the top right corner that chooses between **Retro** and **Plain**.

> **Status (Dec 8, 2026):** This describes the code on the `docs/retro-palette` branch. Current `main` has replaced the toggle with a theme dropdown in the bottom action bar (Retro, Minimal Light, Minimal Dark). On this branch, `sidebar.tsx` also contains unresolved merge conflict markers, so the sidebar switching described below is the intended behavior and does not build as committed.

## Behavior

- Clicking a button applies that mode immediately.
- The default is Retro.
- The choice is saved in `localStorage` under `rexThemeMode`.
- The mode is set as `data-theme="retro"` or `data-theme="plain"` on `<html>`.
- If storage is unavailable, the toggle still works but the choice is not saved.

## What changes

| Area | Changes with the toggle? |
|---|---|
| The toggle itself | Yes |
| Sidebar | Intended to (styles in `sidebarStyles.ts`) |
| Header, query editor, results, action bar | No |

## Appearance

| | Retro mode | Plain mode |
|---|---|---|
| Frame | 3px dark brown border, hard shadow | 1px gray border, rounded |
| Text | Space Mono, bold, uppercase | System font, medium weight |
| Selected button | Cream `#FFF1D6` on brown `#774D2E` | White on dark gray |
| Other button | Dark brown `#3A2A1A` on white | Gray on white |

## Code

| File | Role |
|---|---|
| `app/src/components/ThemeToggle.tsx` | The two buttons and their styles |
| `app/src/theme/useThemeMode.ts` | Shared theme state and saving |
| `app/src/components/sidebarStyles.ts` | Sidebar styles for each mode |
| `app/src/components/body.tsx` | Places the toggle (`fixed top-3 right-4 z-40 w-40`) |

To use the current mode in another component:

```tsx
const { mode, setMode } = useThemeMode();
```

## Accessibility

The buttons are grouped under the label "Page theme", and `aria-pressed` marks the selected one.