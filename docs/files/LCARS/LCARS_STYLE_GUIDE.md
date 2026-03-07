# LCARS Design System — Style Guide
## Discovery/Picard Modern Edition — Ruby on Rails + ViewComponent

> *"The computer is not a tool. It is an environment."*
> — Michael Okuda, LCARS UI Designer, Paramount Pictures

---

## 1. Philosophy & Design DNA

LCARS (Library Computer Access/Retrieval System) is not just a visual style — it is a **design philosophy**: information density without visual noise, purposeful colour as semantic signal, geometry as interface grammar.

The **Discovery/Picard Modern** variant evolves the TNG classic into something sleeker:
- **Darker** — nearly black backgrounds let colour sing with maximum contrast
- **Leaner** — thinner bars, tighter radii, more white space in content areas
- **Colder** — blues and purples become more dominant over warm oranges, though orange retains its role as the primary action colour
- **Precise** — every radius, every gap, every colour assignment carries meaning

### The LCARS Grammar

LCARS has an implicit grammar that makes it feel authentic. Violate these and it immediately reads as wrong:

1. **Black is the canvas.** Content lives on near-black. Never use white or light backgrounds as primary surfaces.
2. **Colour is semantic, not decorative.** Orange = actionable. Blue = informational. Purple = structural chrome. Red = alert. Never swap these roles arbitrarily.
3. **The elbow is sacred.** The curved corner connecting horizontal and vertical bars is the single most recognisable LCARS motif. It must always be present in any full-page layout.
4. **Text is monochrome in content areas.** Coloured text appears only in chrome bars (headers, labels, status indicators). Body content uses white or light-grey.
5. **Rounded ends, sharp junctions.** Horizontal bars end with rounded caps. Where two bars meet (at elbows), the geometry is precise and deliberate.
6. **Everything is labelled.** Every panel, every section, every data group carries an identifier — usually a short number or code, in the bar chrome. This is quintessential LCARS.
7. **Asymmetry is intentional.** The sidebar is always left or right, never centred. The layout is always imbalanced in a deliberate, beautiful way.
8. **The grid is based on multiples.** Sizes derive from a base unit (`--lcars-unit: 56px`). Everything is a multiple or fraction thereof.

---

## 2. Colour System

### CSS Custom Properties (the source of truth)

```css
:root {
  /* === BACKGROUNDS === */
  --lcars-bg-void:        #000000;   /* Pure black — outermost void */
  --lcars-bg-base:        #080810;   /* Near-black, blue-tinted — page background */
  --lcars-bg-surface:     #0d0d1a;   /* Panel/card surface */
  --lcars-bg-surface-alt: #121224;   /* Alternate surface (zebra, hover) */
  --lcars-bg-elevated:    #1a1a2e;   /* Elevated surface (modals, tooltips) */

  /* === PRIMARY ACCENT — ORANGE GOLD === */
  --lcars-orange:         #FF9C00;   /* Primary action, CTA buttons */
  --lcars-orange-warm:    #FFAA33;   /* Hover states, soft emphasis */
  --lcars-orange-muted:   #CC7A00;   /* Disabled, secondary actions */
  --lcars-orange-glow:    rgba(255, 156, 0, 0.25); /* Glow shadow */

  /* === SECONDARY — PURPLE / LILAC === */
  --lcars-lilac:          #CC99FF;   /* Structure chrome, section headers */
  --lcars-purple:         #9966CC;   /* Navigation, sidebar elements */
  --lcars-purple-deep:    #6633AA;   /* Deep structural elements */
  --lcars-purple-glow:    rgba(204, 153, 255, 0.20);

  /* === TERTIARY — BLUE / PERIWINKLE === */
  --lcars-blue:           #9999FF;   /* Informational, links */
  --lcars-blue-light:     #AADDFF;   /* Active states, highlights */
  --lcars-blue-cool:      #6699CC;   /* Subdued info, secondary links */
  --lcars-mariner:        #4477BB;   /* Deep blue, structural */
  --lcars-blue-glow:      rgba(153, 153, 255, 0.20);

  /* === SEMANTIC ALERT COLOURS === */
  --lcars-red:            #FF2020;   /* Danger, critical alert, red alert */
  --lcars-red-dark:       #CC0000;   /* Deep danger */
  --lcars-red-glow:       rgba(255, 32, 32, 0.30);
  --lcars-yellow:         #FFFF33;   /* Warning, caution */
  --lcars-yellow-muted:   #CCCC00;   /* Subdued warning */
  --lcars-green:          #55CC88;   /* Success, online, positive */
  --lcars-green-light:    #88FFAA;   /* Active, live indicator */
  --lcars-green-glow:     rgba(85, 204, 136, 0.25);

  /* === NEUTRALS === */
  --lcars-white:          #F0F0F8;   /* Primary text on dark surfaces */
  --lcars-gray-light:     #BBBBCC;   /* Secondary text */
  --lcars-gray-mid:       #7777AA;   /* Placeholder, disabled text */
  --lcars-gray-dark:      #333355;   /* Borders, dividers */
  --lcars-gray-subtle:    #1E1E35;   /* Subtle borders on dark */

  /* === SPECIAL — PICARD ACCENT COLOURS === */
  --lcars-gold:           #FFCC66;   /* TNG gold, decorative use */
  --lcars-cyan:           #66FFFF;   /* DS9/Picard accent */
  --lcars-pale-canary:    #FFFF99;   /* Data highlight */
  --lcars-hopbush:        #CC6699;   /* Secondary decorative */
}
```

### Colour Roles at a Glance

| Role | Colour | Token | When to use |
|------|--------|-------|-------------|
| **Page background** | `#080810` | `--lcars-bg-base` | The base of every page |
| **Panel surface** | `#0d0d1a` | `--lcars-bg-surface` | Cards, data panels |
| **Primary action** | `#FF9C00` | `--lcars-orange` | Buttons, CTA, active nav |
| **Structure chrome** | `#CC99FF` | `--lcars-lilac` | Sidebars, top/bottom bars |
| **Navigation** | `#9966CC` | `--lcars-purple` | Sidebar nav items |
| **Information** | `#9999FF` | `--lcars-blue` | Links, info panels, labels |
| **Danger / Alert** | `#FF2020` | `--lcars-red` | Errors, red alert, delete |
| **Warning** | `#FFFF33` | `--lcars-yellow` | Caution states |
| **Success / Online** | `#55CC88` | `--lcars-green` | Success, live status |
| **Body text** | `#F0F0F8` | `--lcars-white` | All content text |
| **Secondary text** | `#BBBBCC` | `--lcars-gray-light` | Captions, metadata |

---

## 3. Typography

LCARS uses a distinctive, condensed sans-serif typeface. The modern system uses a two-family approach:

### Font Stack

```css
:root {
  /* Display / Chrome — the iconic LCARS label font */
  --lcars-font-display: 'Antonio', 'Barlow Condensed', 'Bank Gothic', 
                        'Microgramma', 'Eurostile Condensed', sans-serif;

  /* Body / Content — readable, clinical precision */
  --lcars-font-body: 'Rajdhani', 'Exo 2', 'Share Tech', monospace;

  /* Data / Monospace — for numbers, codes, telemetry */
  --lcars-font-mono: 'Share Tech Mono', 'Courier Prime', 'Roboto Mono', monospace;
}
```

**Google Fonts import (recommended):**
```html
<link rel="preconnect" href="https://fonts.googleapis.com">
<link href="https://fonts.googleapis.com/css2?family=Antonio:wght@400;700&family=Rajdhani:wght@300;400;500;600;700&family=Share+Tech+Mono&display=swap" rel="stylesheet">
```

### Type Scale

All chrome labels use `Antonio` in uppercase. Content uses `Rajdhani`. Numbers and codes use `Share Tech Mono`.

```css
:root {
  /* Chrome labels (bar text, nav items, identifiers) */
  --lcars-text-chrome-xs:  0.65rem;   /* Panel ID numbers */
  --lcars-text-chrome-sm:  0.80rem;   /* Secondary bar labels */
  --lcars-text-chrome-md:  1.00rem;   /* Standard bar label */
  --lcars-text-chrome-lg:  1.25rem;   /* Section title in bar */
  --lcars-text-chrome-xl:  1.75rem;   /* Page title in top bar */
  --lcars-text-chrome-2xl: 2.50rem;   /* Hero display text */

  /* Content text (in panels, cards, body) */
  --lcars-text-body-xs:    0.70rem;
  --lcars-text-body-sm:    0.85rem;
  --lcars-text-body-md:    1.00rem;   /* Default body */
  --lcars-text-body-lg:    1.15rem;
  --lcars-text-body-xl:    1.35rem;

  /* Data / numeric */
  --lcars-text-data-sm:    0.75rem;
  --lcars-text-data-md:    1.00rem;
  --lcars-text-data-lg:    1.50rem;
  --lcars-text-data-xl:    2.25rem;
  --lcars-text-data-huge:  4.00rem;   /* Big number readouts */
}
```

### Typography Rules

- **All chrome bar text is UPPERCASE**, tracked at 0.1em–0.15em
- **Content area text uses sentence case** — never shout in content
- **Numbers in data panels use monospace**, right-aligned
- **Font weight in chrome**: 400 (regular) for labels; 700 (bold) for titles and active states
- **Letter spacing**: `0.12em` for chrome labels, `0.05em` for body, `0.08em` for data

---

## 4. Spacing & Grid System

LCARS uses a strict unit-based grid. The base unit is the building block of all dimensions.

```css
:root {
  --lcars-unit:         56px;    /* Base grid unit (u) */
  --lcars-unit-half:    28px;    /* 0.5u */
  --lcars-unit-third:   18px;    /* ~0.33u — bar thickness */
  --lcars-unit-quarter: 14px;    /* 0.25u */

  /* Bar dimensions */
  --lcars-bar-height:   18px;    /* Horizontal bar thickness */
  --lcars-bar-thick:    28px;    /* Thick horizontal bar */

  /* Sidebar dimensions */
  --lcars-sidebar-width:      200px;   /* Main sidebar */
  --lcars-sidebar-width-sm:   160px;   /* Compact sidebar */

  /* Elbow dimensions */
  --lcars-elbow-size:         56px;    /* Elbow box = 1u × 1u */
  --lcars-elbow-radius:       28px;    /* Inner curve radius */

  /* Gap system */
  --lcars-gap-xs:     4px;
  --lcars-gap-sm:     8px;
  --lcars-gap-md:     16px;
  --lcars-gap-lg:     24px;
  --lcars-gap-xl:     32px;
  --lcars-gap-2xl:    48px;

  /* Border radius */
  --lcars-radius-pill:   999px;  /* Fully rounded end-caps */
  --lcars-radius-sm:     4px;
  --lcars-radius-md:     8px;
}
```

---

## 5. Layout Architecture

Every LCARS page follows this structural pattern:

```
┌─────────────────────────────────────────────────────┐
│  [TOP BAR]  ╮                               ╭       │
│  ───────────╯  PAGE TITLE                   ╰──────  │
│  [SIDEBAR]  │                                        │
│  ───────────╯  [CONTENT AREA]                        │
│  [NAV ITEMS]                                         │
│  ───────────╮                               ╭──────  │
│  [BOTTOM]   ╰─────────────────────────────────────   │
└─────────────────────────────────────────────────────┘
```

### Layout Zones

| Zone | Role | Colour |
|------|------|--------|
| **Top bar** | Branding, page title, user info | Lilac + Orange |
| **Sidebar** | Navigation, section identity | Purple |
| **Elbow (top-left)** | Connects top bar to sidebar | Lilac (matches top bar) |
| **Elbow (bottom-left)** | Connects sidebar to bottom bar | Purple (matches sidebar) |
| **Content area** | Main content — black/near-black | Dark surface |
| **Bottom bar** | Pagination, status, credits | Muted blue/purple |

### Page Shell HTML Structure

```html
<div class="lcars-shell">
  <!-- TOP CHROME -->
  <div class="lcars-top-chrome">
    <div class="lcars-elbow left-top lcars-lilac-bg"></div>
    <div class="lcars-top-bar lcars-lilac-bg">
      <span class="lcars-title">STARFLEET SYSTEMS</span>
    </div>
    <div class="lcars-bar horizontal right-end lcars-orange-bg"></div>
  </div>

  <!-- BODY AREA -->
  <div class="lcars-body-area">
    <!-- LEFT SIDEBAR -->
    <div class="lcars-sidebar">
      <nav class="lcars-nav">...</nav>
    </div>

    <!-- MAIN CONTENT -->
    <main class="lcars-content">
      ...
    </main>
  </div>

  <!-- BOTTOM CHROME -->
  <div class="lcars-bottom-chrome">
    <div class="lcars-elbow left-bottom lcars-purple-bg"></div>
    <div class="lcars-bottom-bar lcars-purple-bg"></div>
    <div class="lcars-bar horizontal right-end lcars-blue-bg"></div>
  </div>
</div>
```

---

## 6. Animation & Motion Principles

Discovery-era LCARS has precise, purposeful animation. Never jarring, always functional.

```css
:root {
  /* Easing curves */
  --lcars-ease-sharp:  cubic-bezier(0.4, 0, 0.2, 1);   /* Snappy UI transitions */
  --lcars-ease-smooth: cubic-bezier(0.0, 0, 0.2, 1);   /* Smooth reveals */
  --lcars-ease-spring: cubic-bezier(0.34, 1.56, 0.64, 1); /* Spring bounce */

  /* Durations */
  --lcars-duration-instant:  80ms;
  --lcars-duration-fast:     150ms;
  --lcars-duration-normal:   250ms;
  --lcars-duration-slow:     400ms;
  --lcars-duration-dramatic: 800ms;
}
```

### Motion Rules

1. **Button press**: colour shifts instantly (`80ms`), scale depress subtle (`transform: scale(0.97)`)
2. **Panel reveal**: fade-in + slide from left/right (`250ms`, `ease-smooth`)
3. **Alert pulse**: sinusoidal opacity pulse on red alert indicator (`1.2s infinite`)
4. **Data update**: brief highlight flash on changed values (`150ms orange → transparent`)
5. **Navigation active**: indicator slides to active item, never jumps
6. **Progress bars**: fill animation uses `ease-out`, never `linear`
7. **Scan line effect**: optional CRT scan line animation on data panels

---

## 7. Effects & Visual Language

### Glow Effects

Glow is used sparingly — only on interactive elements and status indicators, never decorative.

```css
/* Active button glow */
.lcars-glow-orange { box-shadow: 0 0 12px var(--lcars-orange-glow); }
.lcars-glow-blue   { box-shadow: 0 0 12px var(--lcars-blue-glow); }
.lcars-glow-red    { box-shadow: 0 0 16px var(--lcars-red-glow), 
                                  0 0 32px var(--lcars-red-glow); }

/* Text glow (use only in chrome bars) */
.lcars-text-glow   { text-shadow: 0 0 8px currentColor; }
```

### Scanline Texture

An optional, subtle scanline overlay gives panels the CRT monitor feel of the show.

```css
.lcars-scanlines::after {
  content: '';
  position: absolute; inset: 0;
  background: repeating-linear-gradient(
    to bottom,
    transparent 0px,
    transparent 2px,
    rgba(0, 0, 0, 0.15) 2px,
    rgba(0, 0, 0, 0.15) 4px
  );
  pointer-events: none;
  z-index: 1;
}
```

### Border Style

Panels use a single-pixel coloured top border (or left border) as an accent — not full borders.

```css
.lcars-panel-orange { border-top: 2px solid var(--lcars-orange); }
.lcars-panel-blue   { border-top: 2px solid var(--lcars-blue); }
.lcars-panel-purple { border-top: 2px solid var(--lcars-lilac); }
.lcars-panel-red    { border-top: 2px solid var(--lcars-red); }
```

---

## 8. Component Catalogue

### 8.1 Buttons

Buttons in LCARS are rectangular with rounded ends (pill shape). They are colour-coded by function.

| Variant | Colour | Use |
|---------|--------|-----|
| `primary` | Orange | Main CTA, submit, confirm |
| `secondary` | Blue | Secondary action, info |
| `danger` | Red | Destructive action, delete, alert |
| `warning` | Yellow | Caution, requires attention |
| `success` | Green | Confirm, online, positive |
| `ghost` | Transparent + purple border | Tertiary, cancel |
| `chrome` | Lilac | Navigation, structural |
| `indicator` | Any colour | Status display, non-interactive |

**Button anatomy:**
- Rounded left end (pill) or fully rounded (`rounded` variant)
- Text: UPPERCASE, `Antonio`, tracked 0.12em
- Minimum width: `--lcars-unit * 2 = 112px`
- Height: `--lcars-unit-half = 28px` (standard), `--lcars-unit-third = 18px` (compact)
- Optional left indicator block (darker shade of button colour, ~20% of button width)

### 8.2 Form Elements

All form inputs follow a unified visual language: dark surface, coloured underline/border, no traditional box styling.

**Text Input:**
- Background: `--lcars-bg-surface`
- Border: none on top/sides; 2px coloured bottom border
- On focus: bottom border becomes `--lcars-orange`; subtle glow
- Text: `Rajdhani`, `--lcars-white`, body-md size
- Label: Chrome style — uppercase `Antonio`, `--lcars-blue`, above the field

**Select / Dropdown:**
- Same visual language as text input
- Custom chevron in `--lcars-orange`
- Dropdown panel: `--lcars-bg-elevated`, bordered in `--lcars-gray-dark`

**Checkbox:**
- Replaced by LCARS square indicator
- Unchecked: `--lcars-bg-surface`, border `--lcars-gray-dark`
- Checked: filled `--lcars-orange`, no tick — LCARS uses solid fill, not tick marks

**Radio Button:**
- Replaced by LCARS rounded indicator
- Selected: filled `--lcars-blue`, with inner highlight

**Toggle:**
- Horizontal pill slider
- Off: `--lcars-gray-dark`; On: `--lcars-orange`
- Knob slides with 150ms spring animation

### 8.3 Tables

LCARS tables have a strict, clinical aesthetic:
- **Header row**: `--lcars-bg-elevated`, text in `--lcars-orange`, uppercase Antonio
- **Rows**: alternate between `--lcars-bg-surface` and `--lcars-bg-surface-alt`
- **Row hover**: subtle `--lcars-orange` left border flash
- **Borders**: only horizontal dividers in `--lcars-gray-dark`; no vertical lines
- **Sortable columns**: indicator in `--lcars-blue`

### 8.4 Navigation

**Sidebar Navigation:**
- Sidebar background: `--lcars-bg-void` (pure black)
- Each nav item is an LCARS element-style block
- Items have a left indicator strip (coloured block)
- Active item: `--lcars-orange` indicator, text `--lcars-white`
- Inactive: `--lcars-purple` indicator, text `--lcars-gray-light`
- Group labels: `--lcars-lilac`, uppercase, chrome style

**Breadcrumb:**
- Separator: `>` or `▸` in `--lcars-blue`
- Current page: `--lcars-orange`

### 8.5 Alerts & Notifications

| Type | Colour | Behaviour |
|------|--------|-----------|
| `info` | Blue | Static panel, left border |
| `success` | Green | Fades after 4s, slide-down entry |
| `warning` | Yellow | Persistent, pulsing border |
| `danger` | Red | Persistent, red alert pulse animation |
| `red-alert` | Red (full) | Full-screen flash + siren styling |

### 8.6 Progress & Gauges

- **Linear progress**: pill-shaped track, filled with `--lcars-orange` (or red if critical)
- **Segmented progress**: bar divided into discrete blocks (very LCARS)
- **Circular gauge**: SVG-based, with percentage display in `Share Tech Mono`
- **Data readout**: large numeric value + label, like a medical scanner

### 8.7 Modals / Dialogs

- Dark overlay: `rgba(0,0,0,0.85)`
- Modal panel: `--lcars-bg-surface`, with full top LCARS bar (orange) bearing the dialog title
- Left sidebar strip in the modal (lilac or blue) for decorative chrome
- Close button: top-right, `--lcars-red` element
- Enter animation: scale from 0.95 + fade, `250ms ease-smooth`

### 8.8 Indicators & Badges

- **Status pill**: small rounded badge, colour-coded, uppercase
- **Scan indicator**: animated horizontal scan line
- **Live indicator**: pulsing green dot
- **Alert count**: orange pill with number (nav badge)

---

## 9. Accessibility

Despite the theatrical aesthetic, full WCAG 2.1 AA compliance is maintained:

- All coloured text meets 4.5:1 contrast ratio on dark backgrounds
- Focus states use `outline: 2px solid var(--lcars-orange)`, offset 2px
- All interactive elements have accessible labels (`aria-label`, `aria-labelledby`)
- Animations respect `prefers-reduced-motion`
- Form errors use both colour and icon + text — never colour alone

```css
@media (prefers-reduced-motion: reduce) {
  *, *::before, *::after {
    animation-duration: 0.01ms !important;
    transition-duration: 0.01ms !important;
  }
}
```

---

## 10. Naming Conventions

### ViewComponent naming: `Lcars::ComponentName`
### CSS class naming: `lcars-[element]-[modifier]`
### Tailwind extension naming: `lcars-*` in config

| Layer | Convention | Example |
|-------|-----------|---------|
| Ruby class | `Lcars::ButtonComponent` | `render Lcars::ButtonComponent.new(variant: :primary)` |
| ERB helper | `lcars_button` | `<%= lcars_button "Confirm", variant: :primary %>` |
| CSS class | `lcars-btn lcars-btn--primary` | BEM-inspired |
| Tailwind token | `text-lcars-orange` | Extended palette |
| CSS custom property | `--lcars-orange` | Design token |

---

## 11. File Structure (Rails)

```
app/
  components/
    lcars/
      layout/
        shell_component.rb + .html.erb
        top_bar_component.rb + .html.erb
        sidebar_component.rb + .html.erb
        bottom_bar_component.rb + .html.erb
        elbow_component.rb + .html.erb
      forms/
        button_component.rb + .html.erb
        input_component.rb + .html.erb
        select_component.rb + .html.erb
        checkbox_component.rb + .html.erb
        radio_component.rb + .html.erb
        toggle_component.rb + .html.erb
        form_group_component.rb + .html.erb
      display/
        panel_component.rb + .html.erb
        table_component.rb + .html.erb
        badge_component.rb + .html.erb
        indicator_component.rb + .html.erb
        progress_component.rb + .html.erb
        gauge_component.rb + .html.erb
        data_readout_component.rb + .html.erb
      feedback/
        alert_component.rb + .html.erb
        toast_component.rb + .html.erb
        modal_component.rb + .html.erb
        red_alert_component.rb + .html.erb
      navigation/
        nav_component.rb + .html.erb
        nav_item_component.rb + .html.erb
        breadcrumb_component.rb + .html.erb
      utility/
        divider_component.rb + .html.erb
        spacer_component.rb + .html.erb
        label_component.rb + .html.erb

  assets/
    stylesheets/
      lcars/
        lcars_base.css          ← joernweissenborn framework
        lcars_tokens.css        ← CSS custom properties
        lcars_extensions.css    ← Custom extensions
        lcars_components.css    ← Component-specific overrides
        lcars_animations.css    ← All keyframe animations

config/
  tailwind.lcars.js             ← Tailwind config extensions

app/javascript/controllers/
  lcars_alert_controller.js
  lcars_progress_controller.js
  lcars_modal_controller.js
  lcars_toast_controller.js
  lcars_toggle_controller.js
```
