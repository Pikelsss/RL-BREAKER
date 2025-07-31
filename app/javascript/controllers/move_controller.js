import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static values = {
    url: String
  }

  connect() {
    window.addEventListener("keydown", this.handleKeydown)
  }

  disconnect() {
    window.removeEventListener("keydown", this.handleKeydown)
  }

  handleKeydown = (event) => {
    let direction

    switch (event.key) {
      case "ArrowUp":
        direction = "north"
        break
      case "ArrowDown":
        direction = "south"
        break
      case "ArrowLeft":
        direction = "west"
        break
      case "ArrowRight":
        direction = "east"
        break
      default:
        return
    }

    fetch(this.urlValue, {
      method: "POST",
      headers: {
        "X-CSRF-Token": document.querySelector('meta[name="csrf-token"]').content,
        "Content-Type": "application/json"
      },
      body: JSON.stringify({ direction: direction })
    }).then(() => {
      window.location.reload()
    })
  }
}
