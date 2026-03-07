// tailwind.lcars.js
// LCARS Design System — Tailwind CSS Extension
// Merge this into your existing tailwind.config.js
//
// Usage in tailwind.config.js:
//   const lcars = require('./config/tailwind.lcars.js')
//   module.exports = { theme: { extend: { ...lcars } }, ... }

module.exports = {
  // ─────────────────────────────────────────────────────────────────
  // COLOUR PALETTE
  // ─────────────────────────────────────────────────────────────────
  colors: {
    lcars: {
      // Backgrounds
      void:        '#000000',
      base:        '#080810',
      surface:     '#0d0d1a',
      'surface-alt': '#121224',
      elevated:    '#1a1a2e',

      // Primary — Orange Gold
      orange: {
        DEFAULT: '#FF9C00',
        warm:    '#FFAA33',
        muted:   '#CC7A00',
        dark:    '#994B00',
      },

      // Secondary — Purple / Lilac
      lilac:  '#CC99FF',
      purple: {
        DEFAULT: '#9966CC',
        deep:    '#6633AA',
        dark:    '#441188',
      },

      // Tertiary — Blue / Periwinkle
      blue: {
        DEFAULT: '#9999FF',
        light:   '#AADDFF',
        cool:    '#6699CC',
        mariner: '#4477BB',
        navy:    '#2244AA',
      },

      // Alerts
      red: {
        DEFAULT: '#FF2020',
        dark:    '#CC0000',
        deep:    '#880000',
      },
      yellow: {
        DEFAULT: '#FFFF33',
        muted:   '#CCCC00',
      },
      green: {
        DEFAULT: '#55CC88',
        light:   '#88FFAA',
        dark:    '#228855',
      },

      // Neutrals
      white:       '#F0F0F8',
      'gray-light': '#BBBBCC',
      'gray-mid':   '#7777AA',
      'gray-dark':  '#333355',
      'gray-subtle': '#1E1E35',

      // Specials
      gold:         '#FFCC66',
      cyan:         '#66FFFF',
      canary:       '#FFFF99',
      hopbush:      '#CC6699',
    },
  },

  // ─────────────────────────────────────────────────────────────────
  // TYPOGRAPHY
  // ─────────────────────────────────────────────────────────────────
  fontFamily: {
    'lcars-display': ['Antonio', 'Barlow Condensed', 'Bank Gothic', 'sans-serif'],
    'lcars-body':    ['Rajdhani', 'Exo 2', 'Share Tech', 'sans-serif'],
    'lcars-mono':    ['Share Tech Mono', 'Courier Prime', 'Roboto Mono', 'monospace'],
  },

  fontSize: {
    'lcars-xs':   ['0.65rem', { lineHeight: '1.2', letterSpacing: '0.12em' }],
    'lcars-sm':   ['0.80rem', { lineHeight: '1.3', letterSpacing: '0.10em' }],
    'lcars-base': ['1.00rem', { lineHeight: '1.4', letterSpacing: '0.08em' }],
    'lcars-lg':   ['1.25rem', { lineHeight: '1.3', letterSpacing: '0.08em' }],
    'lcars-xl':   ['1.75rem', { lineHeight: '1.2', letterSpacing: '0.06em' }],
    'lcars-2xl':  ['2.50rem', { lineHeight: '1.1', letterSpacing: '0.05em' }],
    'lcars-3xl':  ['4.00rem', { lineHeight: '1.0', letterSpacing: '0.03em' }],
    'lcars-data': ['2.25rem', { lineHeight: '1.0', letterSpacing: '0.08em' }],
  },

  // ─────────────────────────────────────────────────────────────────
  // SPACING — based on --lcars-unit (56px)
  // ─────────────────────────────────────────────────────────────────
  spacing: {
    'lcars-bar':      '18px',   // Bar thickness (1/3 unit)
    'lcars-bar-thick': '28px',  // Thick bar (1/2 unit)
    'lcars-unit':     '56px',   // Full unit
    'lcars-unit-2':   '112px',  // 2 units
    'lcars-unit-3':   '168px',  // 3 units
    'lcars-unit-4':   '224px',  // 4 units
    'lcars-sidebar':  '200px',  // Sidebar width
    'lcars-sidebar-sm': '160px',
    'lcars-elbow':    '56px',   // Elbow size
  },

  // ─────────────────────────────────────────────────────────────────
  // BORDER RADIUS
  // ─────────────────────────────────────────────────────────────────
  borderRadius: {
    'lcars-sm':   '4px',
    'lcars-md':   '8px',
    'lcars-pill': '999px',
    'lcars-elbow': '28px',  // Inner radius of elbow
  },

  // ─────────────────────────────────────────────────────────────────
  // BOX SHADOW — Glow effects
  // ─────────────────────────────────────────────────────────────────
  boxShadow: {
    'lcars-orange':  '0 0 12px rgba(255, 156, 0, 0.25)',
    'lcars-orange-strong': '0 0 20px rgba(255, 156, 0, 0.45)',
    'lcars-blue':    '0 0 12px rgba(153, 153, 255, 0.20)',
    'lcars-purple':  '0 0 12px rgba(204, 153, 255, 0.20)',
    'lcars-red':     '0 0 16px rgba(255, 32, 32, 0.30)',
    'lcars-red-strong': '0 0 32px rgba(255, 32, 32, 0.50)',
    'lcars-green':   '0 0 12px rgba(85, 204, 136, 0.25)',
    'lcars-panel':   'inset 0 0 40px rgba(0, 0, 30, 0.60)',
    'lcars-inset':   'inset 0 2px 8px rgba(0, 0, 0, 0.60)',
  },

  // ─────────────────────────────────────────────────────────────────
  // TRANSITION TIMING
  // ─────────────────────────────────────────────────────────────────
  transitionTimingFunction: {
    'lcars-sharp':  'cubic-bezier(0.4, 0, 0.2, 1)',
    'lcars-smooth': 'cubic-bezier(0.0, 0, 0.2, 1)',
    'lcars-spring': 'cubic-bezier(0.34, 1.56, 0.64, 1)',
  },

  transitionDuration: {
    'lcars-instant': '80ms',
    'lcars-fast':    '150ms',
    'lcars-normal':  '250ms',
    'lcars-slow':    '400ms',
  },

  // ─────────────────────────────────────────────────────────────────
  // ANIMATION KEYFRAMES
  // ─────────────────────────────────────────────────────────────────
  keyframes: {
    'lcars-pulse-red': {
      '0%, 100%': { opacity: '1' },
      '50%':      { opacity: '0.4' },
    },
    'lcars-pulse-glow': {
      '0%, 100%': { boxShadow: '0 0 8px rgba(255, 156, 0, 0.20)' },
      '50%':      { boxShadow: '0 0 24px rgba(255, 156, 0, 0.60)' },
    },
    'lcars-data-flash': {
      '0%':   { backgroundColor: 'rgba(255, 156, 0, 0.30)' },
      '100%': { backgroundColor: 'transparent' },
    },
    'lcars-slide-in-left': {
      '0%':   { transform: 'translateX(-20px)', opacity: '0' },
      '100%': { transform: 'translateX(0)',     opacity: '1' },
    },
    'lcars-slide-in-right': {
      '0%':   { transform: 'translateX(20px)',  opacity: '0' },
      '100%': { transform: 'translateX(0)',     opacity: '1' },
    },
    'lcars-slide-down': {
      '0%':   { transform: 'translateY(-16px)', opacity: '0' },
      '100%': { transform: 'translateY(0)',     opacity: '1' },
    },
    'lcars-fade-in': {
      '0%':   { opacity: '0' },
      '100%': { opacity: '1' },
    },
    'lcars-scan': {
      '0%':   { transform: 'translateY(-100%)' },
      '100%': { transform: 'translateY(100%)' },
    },
    'lcars-blink': {
      '0%, 100%': { opacity: '1' },
      '49%':      { opacity: '1' },
      '50%':      { opacity: '0' },
      '99%':      { opacity: '0' },
    },
    'lcars-progress-shimmer': {
      '0%':   { backgroundPosition: '-200% 0' },
      '100%': { backgroundPosition: '200% 0' },
    },
  },

  animation: {
    'lcars-pulse-red':    'lcars-pulse-red 1.2s ease-in-out infinite',
    'lcars-pulse-glow':   'lcars-pulse-glow 2.0s ease-in-out infinite',
    'lcars-data-flash':   'lcars-data-flash 0.4s ease-out forwards',
    'lcars-slide-left':   'lcars-slide-in-left 0.25s cubic-bezier(0.0, 0, 0.2, 1)',
    'lcars-slide-right':  'lcars-slide-in-right 0.25s cubic-bezier(0.0, 0, 0.2, 1)',
    'lcars-slide-down':   'lcars-slide-down 0.25s cubic-bezier(0.0, 0, 0.2, 1)',
    'lcars-fade-in':      'lcars-fade-in 0.3s ease-out',
    'lcars-scan':         'lcars-scan 3.0s linear infinite',
    'lcars-blink':        'lcars-blink 1.0s step-end infinite',
    'lcars-shimmer':      'lcars-progress-shimmer 2.0s linear infinite',
  },

  // ─────────────────────────────────────────────────────────────────
  // Z-INDEX SCALE
  // ─────────────────────────────────────────────────────────────────
  zIndex: {
    'lcars-base':    '1',
    'lcars-chrome':  '10',
    'lcars-nav':     '20',
    'lcars-overlay': '50',
    'lcars-modal':   '100',
    'lcars-toast':   '200',
    'lcars-alert':   '999',
  },
}
