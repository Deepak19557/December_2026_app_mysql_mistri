import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["roleInput", "customerBtn", "mistriBtn", "categoryGroup", "categorySelect", "mistriExtras"]

  connect() {
    this.sync()
  }

  selectCustomer() {
    this.roleInputTarget.value = "customer"
    this.sync()
  }

  selectMistri() {
    this.roleInputTarget.value = "mistri"
    this.sync()
  }

  sync() {
    const isMistri = this.roleInputTarget.value === "mistri"
    this.customerBtnTarget.classList.toggle("bg-brand-gradient", !isMistri)
    this.customerBtnTarget.classList.toggle("text-white", !isMistri)
    this.customerBtnTarget.classList.toggle("text-ink-muted", isMistri)

    this.mistriBtnTarget.classList.toggle("bg-brand-gradient", isMistri)
    this.mistriBtnTarget.classList.toggle("text-white", isMistri)
    this.mistriBtnTarget.classList.toggle("text-ink-muted", !isMistri)

    this.categoryGroupTarget.classList.toggle("hidden", !isMistri)
    if (this.hasMistriExtrasTarget) {
      this.mistriExtrasTarget.classList.toggle("hidden", !isMistri)
    }
    if (this.hasCategorySelectTarget) {
      this.categorySelectTarget.required = isMistri
    }
  }
}
