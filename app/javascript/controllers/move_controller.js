import { Controller } from "@hotwired/stimulus"

export default class extends Controller {
  static values = {
    url: String
  }

  connect() {
    this.direction = "right"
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
        this.setFacing("left")
        break
      case "ArrowRight":
        direction = "east"
        this.setFacing("right")
        break
      default:
        return
    }

    event.preventDefault()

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

      setFacing(direction) {
        const img = document.querySelector("[data-role='player']")
        if (!img) return

        if (direction === "left") {
          img.style.transform = "scaleX(-1)" // flip horizontally
        } else {
          img.style.transform = "scaleX(1)" // face right (default)
        }
      }
    }