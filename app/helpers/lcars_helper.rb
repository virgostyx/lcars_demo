# frozen_string_literal: true

# app/helpers/lcars_helper.rb
module LcarsHelper
  # Returns the navigation group structure for the sidebar nav
  # Customize this to match your app's routes
  def lcars_navigation_groups
    [
      {
        label: "MAIN",
        items: [
          { label: "Dashboard",  path: root_path,     icon: "◈" },
        # Add your routes here
        ]
      },
      {
        label: "ADMINISTRATION",
        items: [
          { label: "Settings",   path: "#",           icon: "⚙" },
          { label: "System Log", path: "#",           icon: "≡" },
        ]
      }
    ]
  end

  # Renders an LCARS page header section (used in content_for :page_header)
  def lcars_page_header(title:, subtitle: nil, id: nil, &block)
    content_tag :div, class: "section-head mb-lg" do
      concat content_tag(:span, title.upcase, class: "chrome-bold")
      concat content_tag(:span, (id || lcars_id), class: "section-label")
    end
  end

  # Shorthand to render any LCARS component
  def lcars_button(label, **options)
    render Lcars::Forms::ButtonComponent.new(label: label, **options)
  end

  def lcars_panel(**options, &block)
    render Lcars::Display::PanelComponent.new(**options), &block
  end

  def lcars_alert(**options)
    render Lcars::Feedback::AlertComponent.new(**options)
  end

  def lcars_badge(text, colour: :orange)
    content_tag :span, text.to_s.upcase,
                class: "lcars-badge lcars-badge--#{colour}"
  end

  def lcars_status_dot(status)
    content_tag :span, "",
                class: "lcars-status-dot lcars-status-dot--#{status}",
                aria: { label: status.to_s }
  end

  private

  def lcars_id
    "#{rand(100..999)}-#{rand(1000..9999)}"
  end
end
