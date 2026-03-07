# frozen_string_literal: true

# app/components/lcars/display/data_readout_component.rb
#
# Large numerical/textual display — like a scanner reading or sensor value.
# Perfect for dashboards, status boards, and monitoring panels.
#
# Usage:
#   <%= render Lcars::Display::DataReadoutComponent.new(
#     value: "9.2",
#     unit: "LY",
#     label: "WARP RANGE",
#     colour: :orange,
#     size: :lg,
#     trend: :up,            # :up, :down, :stable, nil
#     live: true,            # Animated live indicator
#     data_id: "94-2291"     # LCARS identifier
#   ) %>

module Lcars
  module Display
    class DataReadoutComponent < Lcars::ApplicationComponent
      COLOURS = %i[orange blue green red purple white].freeze
      SIZES   = %i[sm md lg xl huge].freeze

      VALUE_SIZE_CLASSES = {
        sm:   "text-xl",
        md:   "text-3xl",
        lg:   "text-4xl",
        xl:   "text-5xl",
        huge: "text-7xl"
      }.freeze

      COLOUR_CLASSES = {
        orange: "lcars-orange-color",
        blue:   "lcars-blue-color",
        green:  "lcars-green-color",
        red:    "lcars-red-color",
        purple: "lcars-lilac-color",
        white:  "lcars-white-color"
      }.freeze

      TREND_SYMBOLS = {
        up:     "▴",
        down:   "▾",
        stable: "▸"
      }.freeze

      TREND_COLOURS = {
        up:     "lcars-green-color",
        down:   "lcars-red-color",
        stable: "lcars-gray-color"
      }.freeze

      def initialize(
        value:,
        unit: nil,
        label: nil,
        colour: :orange,
        size: :lg,
        trend: nil,
        live: false,
        data_id: nil,
        html_class: nil
      )
        @value      = value
        @unit       = unit
        @label      = label
        @colour     = colour.to_sym
        @size       = size.to_sym
        @trend      = trend&.to_sym
        @live       = live
        @data_id    = data_id || format("%05d", rand(99999))
        @html_class = html_class
      end

      def value_classes
        [
          "lcars-data-text",
          VALUE_SIZE_CLASSES[@size],
          COLOUR_CLASSES[@colour]
        ].join(" ")
      end

      def trend_symbol
        TREND_SYMBOLS[@trend]
      end

      def trend_colour_class
        TREND_COLOURS[@trend]
      end
    end
  end
end
