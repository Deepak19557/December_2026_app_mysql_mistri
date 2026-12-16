import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["backdrop", "sidebar"]

  open() {
    this.backdropTarget.classList.remove("hidden")
    this.sidebarTarget.classList.remove("-translate-x-full")
    document.body.classList.add("overflow-hidden")
  }

  close() {
    this.backdropTarget.classList.add("hidden")
    this.sidebarTarget.classList.add("-translate-x-full")
    document.body.classList.remove("overflow-hidden")
  }

  closeOnEscape(event) {
    if (event.key === "Escape") this.close()
  }
}
