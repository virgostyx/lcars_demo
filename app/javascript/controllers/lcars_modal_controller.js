import { Controller } from "@hotwired/stimulus"

export class LcarsModalController extends Controller {
    static targets = ["panel"]

    open() {
        this.element.removeAttribute("hidden")
        this.element.setAttribute("aria-hidden", "false")
        document.body.style.overflow = "hidden"
        this.panelTarget.focus()
        this.dispatch("opened")
    }

    close() {
        this.element.setAttribute("hidden", "")
        this.element.setAttribute("aria-hidden", "true")
        document.body.style.overflow = ""
        this.dispatch("closed")
    }

    backdropClose(event) {
        if (event.target === this.element) this.close()
    }

    stopPropagation(event) {
        event.stopPropagation()
    }
}