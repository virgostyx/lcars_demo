# frozen_string_literal: true

# config/initializers/lookbook.rb
Lookbook.configure do |config|
  config.project_name = "LCARS Design System"
  config.project_logo = nil    # Set path to your logo if you have one

  # Preview paths
  config.preview_paths = [
    Rails.root.join("spec/components/previews").to_s
  ]

  # Auto-refresh on file changes
  config.listen = true

  # Theme
  config.ui_theme = "zinc"

  # Show source code in previews
  config.preview_display_params = {
    background: "#080810"    # LCARS dark background for all previews
  }
end
