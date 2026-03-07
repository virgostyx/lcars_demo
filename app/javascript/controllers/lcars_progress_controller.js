import { Controller } from "@hotwired/stimulus"

export class LcarsProgressController extends Controller {
    static targets = ["fill", "value"]
    static values  = {
        current:  { type: Number, default: 0 },
        max:      { type: Number, default: 100 },
        critical: { type: Number, default: 0 },
    }

    connect() { this._update() }
    currentValueChanged() { this._update() }

    _update() {
        const pct      = Math.min((this.currentValue / this.maxValue) * 100, 100)
        const critical = this.criticalValue > 0 && this.currentValue <= this.criticalValue

        if (this.hasFillTarget) {
            this.fillTarget.style.width = `${pct}%`
            this.fillTarget.classList.toggle("lcars-progress__fill--critical", critical)
        }
        if (this.hasValueTarget) {
            this.valueTarget.textContent =
                this.maxValue === 100 ? `${Math.round(pct)}%` : `${this.currentValue} / ${this.maxValue}`
        }
        this.element.setAttribute("aria-valuenow", this.currentValue)
    }
}