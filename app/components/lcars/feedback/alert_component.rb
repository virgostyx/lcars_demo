# frozen_string_literal: true

# app/components/lcars/feedback/alert_component.rb
#
# LCARS-styled alert/notification panel.
# Handles info, success, warning, danger, and the special "red alert" mode.
#
# Usage:
#   <%= render Lcars::Feedback::AlertComponent.new(
#     type: :danger,
#     title: "HULL BREACH DETECTED",
#     message: "Compartment 7-Alpha is venting atmosphere.",
#     dismissible: true,
#     icon: "⚠"
#   ) %>
#
#   # Red Alert (full-screen mode)
#   <%= render Lcars::Feedback::AlertComponent.new(
#     type: :red_alert,
#     title: "RED ALERT",
#     message: "All hands to battle stations."
#   ) %>

module Lcars
  module Feedback
    class AlertComponent < Lcars::ApplicationComponent
      TYPES = %i[info success warning danger red_alert].freeze

      TYPE_CLASSES = {
        info:      "lcars-alert--info",
        success:   "lcars-alert--success",
        warning:   "lcars-alert--warning",
        danger:    "lcars-alert--danger",
        red_alert: "lcars-alert--danger lcars-red-alert-banner"
      }.freeze

      DEFAULT_ICONS = {
        info:      "ℹ",
        success:   "✓",
        warning:   "⚠",
        danger:    "✕",
        red_alert: "🚨"
      }.freeze

      DEFAULT_TITLES = {
        info:      "INFORMATION",
        success:   "CONFIRMED",
        warning:   "CAUTION",
        danger:    "ALERT",
        red_alert: "RED ALERT"
      }.freeze

      # @param type [Symbol] Alert type
      # @param title [String, nil] Alert title (defaults to type name)
      # @param message [String, nil] Alert body message
      # @param dismissible [Boolean] Show close button
      # @param icon [String, nil] Override icon character
      # @param html_class [String, nil] Additional CSS classes
      def initialize(
        type: :info,
        title: nil,
        message: nil,
        dismissible: false,
        icon: nil,
        html_class: nil
      )
        @type        = type.to_sym
        @title       = title || DEFAULT_TITLES[@type]
        @message     = message
        @dismissible = dismissible
        @icon        = icon || DEFAULT_ICONS[@type]
        @html_class  = html_class
      end

      def alert_classes
        classes = ["lcars-alert"]
        classes << TYPE_CLASSES[@type]
        classes << @html_class if @html_class
        classes.compact.join(" ")
      end

      def red_alert?
        @type == :red_alert
      end
    end
  end
end
