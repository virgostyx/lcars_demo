// app/javascript/application.js

// Core Hotwire
import "@hotwired/turbo-rails"
import { Application } from "@hotwired/stimulus"
import { registerControllers } from "./controllers"

// Initialize Stimulus
const application = Application.start()
window.Stimulus = application

// Register all controllers
registerControllers(application)import "./channels"
