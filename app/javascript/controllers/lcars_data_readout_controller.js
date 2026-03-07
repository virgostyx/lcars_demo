import { Controller } from "@hotwired/stimulus"

export class LcarsDataReadoutController extends Controller {
    static targets = ["value"]
    static values  = { animate: { type: Boolean, default: true } }

    updateValue(newValue) {
        if (!this.hasValueTarget) return
        if (this.animateValue) {
            this.valueTarget.classList.add("animate-lcars-data-flash")
            this._timer = setTimeout(() => {
                this.valueTarget.textContent = newValue
                this.valueTarget.classList.remove("animate-lcars-data-flash")
            }, 80)
        } else {
            this.valueTarget.textContent = newValue
        }
    }

    disconnect() { clearTimeout(this._timer) }
}