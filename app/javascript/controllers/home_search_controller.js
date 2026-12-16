import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["input", "panel", "categories", "mistris"]
  static values = {
    url: String,
    noCategories: { type: String, default: "No matching categories" },
    noProviders: { type: String, default: "No matching providers found" }
  }

  connect() {
    this.timer = null
  }

  focus() {
    this.fetchResults(this.inputTarget.value.trim())
    this.openPanel()
  }

  type() {
    clearTimeout(this.timer)
    this.timer = setTimeout(() => {
      this.fetchResults(this.inputTarget.value.trim())
      this.openPanel()
    }, 150)
  }

  keydown(event) {
    if (event.key === "Enter") {
      event.preventDefault()
      this.submit()
    } else if (event.key === "Escape") {
      this.closePanel()
    }
  }

  submit() {
    const q = this.inputTarget.value.trim()
    const targetUrl = q ? `/mistri/mistris?query=${encodeURIComponent(q)}` : "/mistri/mistris"
    window.location.href = targetUrl
  }

  closeOutside(event) {
    if (!this.element.contains(event.target)) {
      this.closePanel()
    }
  }

  openPanel() {
    this.panelTarget.classList.remove("hidden")
    requestAnimationFrame(() => {
      this.panelTarget.classList.remove("opacity-0", "scale-95")
      this.panelTarget.classList.add("opacity-100", "scale-100")
    })
  }

  closePanel() {
    this.panelTarget.classList.add("opacity-0", "scale-95")
    this.panelTarget.classList.remove("opacity-100", "scale-100")
    setTimeout(() => {
      if (this.panelTarget.classList.contains("opacity-0")) {
        this.panelTarget.classList.add("hidden")
      }
    }, 150)
  }

  async fetchResults(query) {
    try {
      const response = await fetch(`${this.urlValue}?query=${encodeURIComponent(query)}`, {
        headers: { Accept: "application/json" }
      })
      if (!response.ok) return
      const data = await response.json()
      this.renderCategories(data.categories || [])
      this.renderMistris(data.mistris || [])
    } catch (_err) {
      // Ignore transient abort/network errors
    }
  }

  renderCategories(categories) {
    if (categories.length === 0) {
      this.categoriesTarget.innerHTML = `<p class="px-2 py-2 text-xs text-slate-500">${this.noCategoriesValue}</p>`
      return
    }
    this.categoriesTarget.innerHTML = categories
      .map(
        (cat) => `
      <a href="${cat.booking_url}" class="flex items-center justify-between rounded-xl px-3 py-2 text-sm hover:bg-indigo-50 transition">
        <div>
          <p class="font-bold text-ink">${this.escapeHtml(cat.name)}</p>
          <p class="text-[11px] text-ink-muted">${cat.mistris_count} Mistri available</p>
        </div>
        <span class="text-xs font-bold text-indigo-700">Book →</span>
      </a>`
      )
      .join("")
  }

  renderMistris(mistris) {
    if (mistris.length === 0) {
      this.mistrisTarget.innerHTML = `<p class="px-2 py-2 text-xs text-slate-500">${this.noProvidersValue}</p>`
      return
    }
    this.mistrisTarget.innerHTML = mistris
      .map(
        (m) => `
      <a href="${m.profile_url}" class="flex items-center justify-between rounded-xl px-3 py-2 text-sm hover:bg-indigo-50 transition">
        <div class="min-w-0">
          <p class="font-bold text-ink truncate">${this.escapeHtml(m.name)} ${m.verified ? '<span class="ml-1 text-[10px] font-bold text-emerald-700 bg-emerald-50 px-1.5 py-0.5 rounded-full">Verified</span>' : ""}</p>
          <p class="text-[11px] text-ink-muted truncate">${this.escapeHtml(m.category_name)} • ${m.experience_years}+ yrs</p>
        </div>
        <span class="text-xs font-extrabold text-teal-700 shrink-0">${m.formatted_rate || "Free Quote"}</span>
      </a>`
      )
      .join("")
  }

  escapeHtml(str) {
    const div = document.createElement("div")
    div.textContent = str || ""
    return div.innerHTML
  }
}
