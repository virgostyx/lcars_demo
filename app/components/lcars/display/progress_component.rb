# frozen_string_literal: true

# app/components/lcars/display/progress_component.rb
#
# LCARS progress indicators: linear, segmented, and data readout.
#
# Usage:
#   # Linear progress bar
#   <%= render Lcars::Display::ProgressComponent.new(
#     value: 73,
#     max: 100,
#     label: "WARP CORE EFFICIENCY",
#     style: :linear,
#     colour: :orange,
#     show_value: true,
#     animated: true
#   ) %>
#
#   # Segmented progress (very LCARS)
#   <%= render Lcars::Display::ProgressComponent.new(
#     value: 6,
#     max: 10,
#     label: "SHIELD INTEGRITY",
#     style: :segmented,
#     colour: :blue
#   ) %>

module Lcars
  module Display
    class ProgressComponent < Lcars::ApplicationComponent
      STYLES  = %i[linear segmented].freeze
      COLOURS = %i[orange blue green red purple].freeze

      COLOUR_CLASSES = {
        orange: "",                        # default
        blue:   "lcars-progress--blue",
        green:  "lcars-progress--green",
        red:    "lcars-progress--red",
        purple: "lcars-progress--purple"
      }.freeze

      SEGMENT_COLOUR_CLASSES = {
        orange: "lcars-progress-segments__segment--filled",
        blue:   "lcars-progress-segments__segment--filled-blue",
        green:  "lcars-progress-segments__segment--filled-green",
        red:    "lcars-progress-segments__segment--filled-red"
      }.freeze

      # @param value [Numeric] Current value
      # @param max [Numeric] Maximum value (100 for percentages)
      # @param label [String, nil] Progress label
      # @param style [Symbol] :linear or :segmented
      # @param colour [Symbol] Bar colour
      # @param show_value [Boolean] Show percentage/value text
      # @param animated [Boolean] Apply shimmer animation
      # @param critical_threshold [Numeric, nil] Below this = red/danger
      def initialize(
        value:,
        max: 100,
        label: nil,
        style: :linear,
        colour: :orange,
        show_value: true,
        animated: false,
        critical_threshold: nil
      )
        @value              = value.to_f
        @max                = max.to_f
        @label              = label
        @style              = style.to_sym
        @colour             = colour.to_sym
        @show_value         = show_value
        @animated           = animated
        @critical_threshold = critical_threshold
      end

      def percentage
        return 0 if @max.zero?
        [(@value / @max * 100).round(1), 100].min
      end

      def critical?
        @critical_threshold && @value <= @critical_threshold
      end

      def effective_colour
        critical? ? :red : @colour
      end

      def progress_classes
        classes = ["lcars-progress"]
        classes << COLOUR_CLASSES[effective_colour]
        classes << "lcars-progress--critical" if critical?
        classes.compact.join(" ")
      end

      def fill_classes
        classes = ["lcars-progress__fill"]
        classes << "lcars-progress__fill--animated" if @animated && !critical?
        classes.join(" ")
      end

      def segment_filled_class
        SEGMENT_COLOUR_CLASSES[effective_colour] || SEGMENT_COLOUR_CLASSES[:orange]
      end

      def filled_segments
        return 0 if @max.zero?
        (@value / @max * @max.round).round
      end

      def display_value
        if @max == 100
          "#{percentage.to_i}%"
        else
          "#{@value.to_i} / #{@max.to_i}"
        end
      end
    end
  end
end
