# frozen_string_literal: true

# app/components/lcars/display/panel_component.rb
#
# The primary content container in LCARS. A panel is a framed data area
# with a coloured top border, optional header with title and ID,
# and optional decorative left accent strip.
#
# Usage:
#   <%= render Lcars::Display::PanelComponent.new(
#     title: "CREW MANIFEST",
#     panel_id: "CM-001",
#     colour: :orange,
#     accented: true,
#     scanlines: false,
#     collapsible: false
#   ) do %>
#     <p>Panel content here</p>
#   <% end %>

module Lcars
  module Display
    class PanelComponent < Lcars::ApplicationComponent
      COLOURS = %i[orange blue purple red green].freeze

      COLOUR_CLASSES = {
        orange: "lcars-panel--orange",  # default (no class needed)
        blue:   "lcars-panel--blue",
        purple: "lcars-panel--purple",
        red:    "lcars-panel--red",
        green:  "lcars-panel--green"
      }.freeze

      TITLE_COLOUR_CLASSES = {
        orange: "lcars-orange-color",
        blue:   "lcars-blue-color",
        purple: "lcars-lilac-color",
        red:    "lcars-red-color",
        green:  "lcars-green-color"
      }.freeze

      # @param title [String, nil] Panel section title
      # @param panel_id [String, nil] LCARS identifier shown in header
      # @param colour [Symbol] Border and accent colour
      # @param accented [Boolean] Show left decorative accent strip
      # @param scanlines [Boolean] Apply CRT scanline texture
      # @param collapsible [Boolean] Allow panel to be collapsed
      # @param collapsed [Boolean] Initial collapsed state
      # @param html_class [String, nil] Additional CSS classes
      def initialize(
        title: nil,
        panel_id: nil,
        colour: :orange,
        accented: false,
        scanlines: false,
        collapsible: false,
        collapsed: false,
        html_class: nil
      )
        @title       = title
        @panel_id    = panel_id || generate_panel_id
        @colour      = colour.to_sym
        @accented    = accented
        @scanlines   = scanlines
        @collapsible = collapsible
        @collapsed   = collapsed
        @html_class  = html_class
      end

      def panel_classes
        classes = ["lcars-panel"]
        classes << COLOUR_CLASSES[@colour] if @colour != :orange
        classes << "lcars-panel--accented" if @accented
        classes << "lcars-scanlines" if @scanlines
        classes << "lcars-panel--collapsible" if @collapsible
        classes << "lcars-panel--collapsed" if @collapsed
        classes << @html_class if @html_class
        classes.compact.join(" ")
      end

      def title_colour_class
        TITLE_COLOUR_CLASSES[@colour]
      end

      def show_header?
        @title.present? || @panel_id.present?
      end

      private

      def generate_panel_id
        "#{rand(100..999)}-#{rand(1000..9999)}"
      end
    end
  end
end
