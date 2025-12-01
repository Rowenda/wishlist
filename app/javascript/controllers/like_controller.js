import { Controller } from "@hotwired/stimulus"

// Connects to data-controller="like"
export default class extends Controller {
  static targets = ["item"]

  indent(event) {
    event.preventDefault();
    const url = event.currentTarget.getAttribute("href");
    const item = event.currentTarget.closest("[data-like-target='item']");
    const display = item.querySelector("[data-like-target='display']");

    fetch(url, {
      method: "POST",
      headers: {
        "Accept": "application/json",
        "X-Requested-With": "XMLHttpRequest",
        "X-CSRF-Token": document.querySelector('meta[name="csrf-token"]').getAttribute('content')
      }
    })
    .then(response => response.json())
    .then(data => {
      display.textContent = data.likes_count;
    })
    .catch(error => console.error("Error:", error));
  }
}
