import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["launcher", "panel", "log", "input", "sendButton", "langButton", "suggestions", "greeting"]
  static values = {
    url: String,
    switched: Object
  }

  connect() {
    this.lang = "bgh"
  }

  toggle() {
    if (this.panelTarget.hidden) {
      this.panelTarget.hidden = false
      this.launcherTarget.setAttribute("aria-expanded", "true")
      this.inputTarget.focus()
    } else {
      this.close()
    }
  }

  close() {
    this.panelTarget.hidden = true
    this.launcherTarget.setAttribute("aria-expanded", "false")
  }

  chooseLang(event) {
    const chosen = event.params.lang
    this.lang = chosen
    this.langButtonTargets.forEach((btn) => {
      const active = btn.dataset.chatbotLangParam === chosen
      btn.setAttribute("aria-pressed", active ? "true" : "false")
    })
    const switchedText = this.switchedValue[chosen]
    if (switchedText) {
      this.appendBotMessage(switchedText)
    }
  }

  ask(event) {
    const question = event.params.question
    this.submitQuestion(question)
  }

  send(event) {
    event.preventDefault()
    const question = this.inputTarget.value.trim()
    if (!question) return
    this.inputTarget.value = ""
    this.submitQuestion(question)
  }

  async submitQuestion(question) {
    this.appendUserMessage(question)
    if (this.hasSuggestionsTarget) {
      this.suggestionsTarget.classList.add("hidden")
    }
    this.sendButtonTarget.disabled = true

    try {
      const csrf = document.querySelector("meta[name='csrf-token']")?.content
      const res = await fetch(this.urlValue, {
        method: "POST",
        headers: {
          "Content-Type": "application/json",
          Accept: "application/json",
          "X-CSRF-Token": csrf
        },
        body: JSON.stringify({ message: question, lang: this.lang })
      })
      const data = await res.json()
      this.appendBotMessage(data.reply || "Please check our Help Center for details.")
    } catch (_err) {
      this.appendBotMessage("Could not reach helper right now. Please try again.")
    } finally {
      this.sendButtonTarget.disabled = false
    }
  }

  appendUserMessage(text) {
    const bubble = document.createElement("div")
    bubble.className = "ml-auto max-w-[85%] w-fit rounded-2xl rounded-tr-md bg-indigo-700 text-white px-3.5 py-2.5 text-sm leading-relaxed"
    bubble.textContent = text
    this.logTarget.appendChild(bubble)
    this.logTarget.scrollTop = this.logTarget.scrollHeight
  }

  appendBotMessage(text) {
    const bubble = document.createElement("div")
    bubble.className = "max-w-[85%] w-fit rounded-2xl rounded-tl-md bg-white border border-line px-3.5 py-2.5 text-sm leading-relaxed text-ink whitespace-pre-line"
    bubble.textContent = text
    this.logTarget.appendChild(bubble)
    this.logTarget.scrollTop = this.logTarget.scrollHeight
  }
}
