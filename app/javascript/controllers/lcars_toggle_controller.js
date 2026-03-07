import { Controller } from "@hotwired/stimulus"

export class LcarsToggleController extends Controller {
    connect() {
        this.element.setAttribute("role", "switch")
        this.element.setAttribute("aria-checked", String(this.element.checked))
    }

    change() {
        this.element.setAttribute("aria-checked", String(this.element.checked))
        this.dispatch("changed", { detail: { checked: this.element.checked } })
    }
}