import { Controller } from "@hotwired/stimulus";

export default class extends Controller {
  connect() {
    this.element.textContent = "Hello World!";
  }
  initialize() {
    this.element.textContent = "Hello World!";
  }
  hello(event) {
    const newElement = event.detail?.newElement;

    if (newElement) {
      newElement.textContent = "Hello World!";
    }
  }
  tt(P) {
    console.log("tt");
  }
}
