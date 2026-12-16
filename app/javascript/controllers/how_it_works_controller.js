import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["customerPanel", "mistriPanel", "customerTab", "mistriTab", "stepCard", "stepCounter"]

  connect() {
    this.activeStep = 1
  }

  showCustomer() {
    this.customerPanelTarget.classList.remove("hidden")
    this.mistriPanelTarget.classList.add("hidden")
    this.customerTabTarget.classList.add("bg-brand-gradient", "text-white", "shadow-md")
    this.customerTabTarget.classList.remove("text-ink-muted")
    this.mistriTabTarget.classList.remove("bg-brand-gradient", "text-white", "shadow-md")
    this.mistriTabTarget.classList.add("text-ink-muted")
  }

  showMistri() {
    this.mistriPanelTarget.classList.remove("hidden")
    this.customerPanelTarget.classList.add("hidden")
    this.mistriTabTarget.classList.add("bg-brand-gradient", "text-white", "shadow-md")
    this.mistriTabTarget.classList.remove("text-ink-muted")
    this.customerTabTarget.classList.remove("bg-brand-gradient", "text-white", "shadow-md")
    this.customerTabTarget.classList.add("text-ink-muted")
  }

  selectStep(event) {
    const step = Number(event.params.step)
    this.activeStep = step
    if (this.hasStepCounterTarget) {
      this.stepCounterTarget.textContent = `Step ${step} / 6`
    }
    this.stepCardTargets.forEach((card) => {
      const cardStep = Number(card.dataset.step)
      card.classList.toggle("ring-2", cardStep === step)
      card.classList.toggle("ring-indigo-500", cardStep === step)
      card.classList.toggle("bg-indigo-50/40", cardStep === step)
    })
  }
}
