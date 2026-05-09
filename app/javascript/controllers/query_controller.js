import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static targets = ["input", "form", "submitBtn"]

  submitOnCtrlEnter(event) {
    if ((event.ctrlKey || event.metaKey) && event.key === "Enter") {
      event.preventDefault()
      this.formTarget.requestSubmit()
    }
  }

  loadExample(event) {
    const sql = event.currentTarget.dataset.sql
    const editor = this.element.closest(".editor-panel")?.querySelector(".sql-editor")
    if (editor) {
      editor.value = sql
      editor.focus()
    }

    document.querySelectorAll(".example-btn").forEach(btn => btn.classList.remove("active"))
    event.currentTarget.classList.add("active")
  }
}
