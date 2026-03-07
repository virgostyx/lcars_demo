import { Controller } from "@hotwired/stimulus"

export class LcarsToastController extends Controller {
    static values = { duration: { type: Number, default: 4000 } }

    connect() {
        // Animate in
        requestAnimationFrame(() => {
            this.element.style.animation = "lcars-slide-down 0.25s cubic-bezier(0.0, 0, 0.2, 1)"
        })
        if (this.durationValue > 0) {
            this._timer = setTimeout(() => this._dismiss(), this.durationValue)
        }
    }

    disconnect() { clearTimeout(this._timer) }

    dismiss() { this._dismiss() }

    _dismiss() {
        this.element.style.transition = "opacity 0.2s ease, transform 0.2s ease"
        this.element.style.opacity    = "0"
        this.element.style.transform  = "translateY(-12px)"
        setTimeout(() => this.element.remove(), 220)
    }
}