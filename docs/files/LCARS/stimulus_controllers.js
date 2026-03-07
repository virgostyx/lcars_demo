// ═══════════════════════════════════════════════════════════════════════════
// LCARS STIMULUS CONTROLLERS
// ═══════════════════════════════════════════════════════════════════════════
// Place each controller in app/javascript/controllers/
// Register them in app/javascript/controllers/index.js

// ─────────────────────────────────────────────────────────────────────────
// lcars_modal_controller.js
// ─────────────────────────────────────────────────────────────────────────
// import { Controller } from "@hotwired/stimulus"
//
// export default class extends Controller {
//   static targets = ["panel"]
//
//   open() {
//     this.element.removeAttribute("hidden")
//     this.element.focus()
//     document.body.style.overflow = "hidden"
//   }
//
//   close() {
//     this.element.setAttribute("hidden", "")
//     document.body.style.overflow = ""
//     this.dispatch("closed")
//   }
//
//   backdropClose(event) {
//     if (event.target === this.element) this.close()
//   }
//
//   stopPropagation(event) {
//     event.stopPropagation()
//   }
// }

// ─────────────────────────────────────────────────────────────────────────
// lcars_alert_controller.js
// ─────────────────────────────────────────────────────────────────────────
// import { Controller } from "@hotwired/stimulus"
//
// export default class extends Controller {
//   static targets = ["container"]
//   static values  = { autoDismiss: Number }  // ms, 0 = no auto-dismiss
//
//   connect() {
//     if (this.autoDismissValue > 0) {
//       this.timer = setTimeout(() => this.dismiss(), this.autoDismissValue)
//     }
//   }
//
//   disconnect() {
//     clearTimeout(this.timer)
//   }
//
//   dismiss() {
//     this.element.style.transition = "opacity 0.25s ease, transform 0.25s ease"
//     this.element.style.opacity = "0"
//     this.element.style.transform = "translateY(-8px)"
//     setTimeout(() => this.element.remove(), 260)
//   }
// }

// ─────────────────────────────────────────────────────────────────────────
// lcars_panel_controller.js
// ─────────────────────────────────────────────────────────────────────────
// import { Controller } from "@hotwired/stimulus"
//
// export default class extends Controller {
//   static targets  = ["body", "toggle", "icon"]
//   static values   = { collapsed: Boolean }
//
//   toggle() {
//     this.collapsedValue = !this.collapsedValue
//   }
//
//   collapsedValueChanged() {
//     if (this.hasBodyTarget) {
//       this.bodyTarget.hidden = this.collapsedValue
//     }
//     if (this.hasIconTarget) {
//       this.iconTarget.textContent = this.collapsedValue ? "▶" : "▼"
//     }
//     if (this.hasToggleTarget) {
//       this.toggleTarget.setAttribute("aria-expanded", !this.collapsedValue)
//     }
//   }
// }

// ─────────────────────────────────────────────────────────────────────────
// lcars_progress_controller.js
// ─────────────────────────────────────────────────────────────────────────
// Used for dynamic progress updates via Turbo Streams or ActionCable
//
// import { Controller } from "@hotwired/stimulus"
//
// export default class extends Controller {
//   static targets = ["fill", "value", "label"]
//   static values  = {
//     current:   Number,
//     max:       { type: Number, default: 100 },
//     critical:  { type: Number, default: 0 },
//     animated:  { type: Boolean, default: true }
//   }
//
//   connect() {
//     this.update()
//   }
//
//   currentValueChanged() {
//     this.update()
//   }
//
//   update() {
//     const pct = Math.min((this.currentValue / this.maxValue) * 100, 100)
//     const isCritical = this.criticalValue > 0 && this.currentValue <= this.criticalValue
//
//     if (this.hasFillTarget) {
//       this.fillTarget.style.width = `${pct}%`
//       this.fillTarget.classList.toggle("lcars-progress__fill--critical", isCritical)
//     }
//
//     if (this.hasValueTarget) {
//       this.valueTarget.textContent = this.maxValue === 100
//         ? `${Math.round(pct)}%`
//         : `${this.currentValue} / ${this.maxValue}`
//     }
//
//     this.element.setAttribute("aria-valuenow", this.currentValue)
//   }
//
//   // Called from ActionCable or Turbo Stream:
//   // lcarsProgressController.currentValue = newValue
// }

// ─────────────────────────────────────────────────────────────────────────
// lcars_toggle_controller.js
// ─────────────────────────────────────────────────────────────────────────
// import { Controller } from "@hotwired/stimulus"
//
// export default class extends Controller {
//   connect() {
//     this.element.setAttribute("role", "switch")
//     this.element.setAttribute("aria-checked", this.element.checked)
//   }
//
//   change() {
//     this.element.setAttribute("aria-checked", this.element.checked)
//     this.dispatch("changed", { detail: { checked: this.element.checked } })
//   }
// }

// ─────────────────────────────────────────────────────────────────────────
// lcars_data_readout_controller.js
// ─────────────────────────────────────────────────────────────────────────
// For live-updating numeric readouts via ActionCable / Turbo Streams
//
// import { Controller } from "@hotwired/stimulus"
//
// export default class extends Controller {
//   static targets = ["value"]
//   static values  = { animate: { type: Boolean, default: true } }
//
//   updateValue(newValue) {
//     if (!this.hasValueTarget) return
//
//     if (this.animateValue) {
//       this.valueTarget.classList.add("animate-lcars-data-flash")
//       setTimeout(() => {
//         this.valueTarget.textContent = newValue
//         this.valueTarget.classList.remove("animate-lcars-data-flash")
//       }, 80)
//     } else {
//       this.valueTarget.textContent = newValue
//     }
//   }
// }

// ─────────────────────────────────────────────────────────────────────────
// lcars_red_alert_controller.js
// ─────────────────────────────────────────────────────────────────────────
// import { Controller } from "@hotwired/stimulus"
//
// export default class extends Controller {
//   static values = { active: Boolean }
//
//   activate() {
//     this.activeValue = true
//   }
//
//   deactivate() {
//     this.activeValue = false
//   }
//
//   activeValueChanged() {
//     document.body.classList.toggle("lcars-red-alert-mode", this.activeValue)
//     this.element.setAttribute("aria-live", this.activeValue ? "assertive" : "polite")
//   }
// }
