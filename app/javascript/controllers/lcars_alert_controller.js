import { Controller } from "@hotwired/stimulus"

export class LcarsAlertController extends Controller {
    static values = { autoDismiss: { type: Number, default: 0 } }

    connect() {
        if (this.autoDismissValue > 0) {
            this._timer = setTimeout(() => this.dismiss(), this.autoDismissValue)
        }
    }

    disconnect() {
        clearTimeout(this._timer)
    }

    dismiss() {
        this.element.style.transition = "opacity 0.25s ease, transform 0.25s ease"
        this.element.style.opacity = "0"
        this.element.style.transform = "translateY(-8px)"
        setTimeout(() => this.element.remove(), 260)
    }
}