import { Controller } from "@hotwired/stimulus"

export class LcarsPanelController extends Controller {
    static targets = ["body", "toggle", "icon"]
    static values  = { collapsed: { type: Boolean, default: false } }

    toggle() {
        this.collapsedValue = !this.collapsedValue
    }

    collapsedValueChanged() {
        if (this.hasBodyTarget) {
            this.bodyTarget.hidden = this.collapsedValue
        }
        if (this.hasIconTarget) {
            this.iconTarget.textContent = this.collapsedValue ? "▶" : "▼"
        }
        if (this.hasToggleTarget) {
            this.toggleTarget.setAttribute("aria-expanded", String(!this.collapsedValue))
        }
        this.dispatch("toggled", { detail: { collapsed: this.collapsedValue } })
    }
}