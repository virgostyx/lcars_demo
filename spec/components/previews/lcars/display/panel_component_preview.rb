# frozen_string_literal: true

# spec/components/previews/lcars/display/panel_component_preview.rb
# @label Panels
# @logical_path lcars/display

class Lcars::Display::PanelComponentPreview < ViewComponent::Preview
  # Basic panel with title
  def default
    render Lcars::Display::PanelComponent.new(
      title: "MISSION STATUS",
      panel_id: "MSN-0042"
    ) do
      "<p style='color: #BBBBCC;'>Panel content goes here.</p>".html_safe
    end
  end

  # @param colour select { choices: [orange, blue, purple, red, green] }
  def coloured(colour: "blue")
    render Lcars::Display::PanelComponent.new(
      title: "SENSOR ARRAY",
      colour: colour.to_sym
    ) do
      "<p style='color: #BBBBCC;'>Panel with #{colour} colour accent.</p>".html_safe
    end
  end

  # Accented panel (left strip)
  def accented
    render Lcars::Display::PanelComponent.new(
      title: "ENGINEERING REPORT",
      colour: :orange,
      accented: true
    ) do
      "<p style='color: #BBBBCC;'>This panel has a decorative left accent strip.</p>".html_safe
    end
  end

  # Collapsible panel
  def collapsible
    render Lcars::Display::PanelComponent.new(
      title: "CREW MANIFEST",
      collapsible: true
    ) do
      "<p style='color: #BBBBCC;'>Collapsible content area.</p>".html_safe
    end
  end
end
