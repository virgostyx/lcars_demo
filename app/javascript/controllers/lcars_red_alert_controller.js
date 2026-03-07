import { Controller } from "@hotwired/stimulus"

export class LcarsRedAlertController extends Controller {
    static values = { active: Boolean }

    activate()   { this.activeValue = true }
    deactivate() { this.activeValue = false }
    toggle()     { this.activeValue = !this.activeValue }

    activeValueChanged() {
        document.body.classList.toggle("lcars-red-alert-mode", this.activeValue)
        if (this.activeValue) {
            this.dispatch("activated")
        } else {
            this.dispatch("deactivated")
        }
    }
}