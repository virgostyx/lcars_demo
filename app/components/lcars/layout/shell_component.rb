# frozen_string_literal: true

# app/components/lcars/layout/shell_component.rb
#
# The outermost page wrapper. Renders the complete LCARS chrome:
# top bar (with elbow), sidebar slot, content area, and bottom bar.
#
# Usage:
#   <%= render Lcars::Layout::ShellComponent.new(
#     title: "STARFLEET SYSTEMS",
#     page_id: "SF-001",
#     top_color: :lilac,
#     sidebar_color: :purple,
#     red_alert: false
#   ) do |shell| %>
#     <% shell.with_sidebar do %>
#       <%= render Lcars::Navigation::NavComponent.new(items: @nav_items) %>
#     <% end %>
#     <% shell.with_content do %>
#       <h1>Main content here</h1>
#     <% end %>
#   <% end %>

module Lcars
  module Layout
    class ShellComponent < Lcars::ApplicationComponent
      renders_one :sidebar
      renders_one :content

      COLOUR_MAP = {
        orange: "lcars-orange-bg",
        lilac:  "lcars-lilac-bg",
        purple: "lcars-purple-bg",
        blue:   "lcars-blue-bg",
        red:    "lcars-red-bg",
        green:  "lcars-green-bg",
        mariner: "lcars-mariner-bg"
      }.freeze

      # @param title [String] Page/app title shown in the top bar
      # @param page_id [String] LCARS identifier code shown in top-right
      # @param top_color [Symbol] Colour of top bar + top-left elbow
      # @param sidebar_color [Symbol] Colour of sidebar chrome + bottom-left elbow
      # @param bottom_color [Symbol] Colour of bottom bar (defaults to blue)
      # @param red_alert [Boolean] Activates red alert mode (flashing red chrome)
      # @param html_class [String] Additional CSS classes on the shell wrapper
      def initialize(
        title: "LCARS",
        page_id: nil,
        top_color: :lilac,
        sidebar_color: :purple,
        bottom_color: :mariner,
        red_alert: false,
        html_class: nil
      )
        @title        = title
        @page_id      = page_id || generate_id
        @top_color    = top_color
        @sidebar_color = sidebar_color
        @bottom_color = bottom_color
        @red_alert    = red_alert
        @html_class   = html_class
      end

      def shell_classes
        classes = ["lcars-shell"]
        classes << "lcars-red-alert-mode" if @red_alert
        classes << @html_class if @html_class
        classes.join(" ")
      end

      def top_elbow_class
        "lcars-elbow left-top #{COLOUR_MAP[@top_color]}"
      end

      def top_bar_class
        "lcars-bar horizontal fill #{COLOUR_MAP[@top_color]}"
      end

      def bottom_elbow_class
        "lcars-elbow left-bottom #{COLOUR_MAP[@sidebar_color]}"
      end

      def bottom_bar_class
        "lcars-bar horizontal fill #{COLOUR_MAP[@bottom_color]}"
      end

      private

      def generate_id
        format("%05d", rand(99999))
      end
    end
  end
end
