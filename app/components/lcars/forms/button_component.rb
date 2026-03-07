# frozen_string_literal: true

# app/components/lcars/forms/button_component.rb
#
# The fundamental LCARS interactive element.
# Renders as a button or link with LCARS styling.
#
# Usage:
#   <%= render Lcars::Forms::ButtonComponent.new(
#     label: "CONFIRM",
#     variant: :primary,
#     size: :md,
#     indicator: true,
#     href: nil,         # Set to render as <a> tag
#     disabled: false,
#     loading: false,
#     icon: "★",         # Optional prefix character/icon
#     data: {},          # Additional data attributes (Turbo, Stimulus, etc.)
#     html_class: nil
#   ) %>
#
# Variants: :primary, :secondary, :danger, :warning, :success, :chrome, :ghost
# Sizes:    :sm, :md, :lg, :xl

module Lcars
  module Forms
    class ButtonComponent < Lcars::ApplicationComponent
      VARIANTS = %i[primary secondary danger warning success chrome ghost indicator_only].freeze
      SIZES    = %i[sm md lg xl].freeze

      VARIANT_CLASSES = {
        primary:        "lcars-btn--primary",
        secondary:      "lcars-btn--secondary",
        danger:         "lcars-btn--danger",
        warning:        "lcars-btn--warning",
        success:        "lcars-btn--success",
        chrome:         "lcars-btn--chrome",
        ghost:          "lcars-btn--ghost",
        indicator_only: "lcars-btn--chrome lcars-btn--indicator"
      }.freeze

      SIZE_CLASSES = {
        sm: "lcars-btn--sm",
        md: "lcars-btn--md",
        lg: "lcars-btn--lg",
        xl: "lcars-btn--xl"
      }.freeze

      INDICATOR_COLOURS = {
        primary:   "bg-lcars-orange-dark",
        secondary: "bg-lcars-blue-navy",
        danger:    "bg-lcars-red-dark",
        warning:   "bg-lcars-yellow-muted",
        success:   "bg-lcars-green-dark",
        chrome:    "bg-lcars-purple-deep",
        ghost:     "bg-lcars-gray-dark"
      }.freeze

      # @param label [String] Button text
      # @param variant [Symbol] Visual variant
      # @param size [Symbol] Size variant
      # @param indicator [Boolean] Show left indicator block (authentic LCARS style)
      # @param href [String, nil] If set, renders as anchor tag instead of button
      # @param method [Symbol] HTTP method for link (used with Rails link helpers)
      # @param disabled [Boolean] Disabled state
      # @param loading [Boolean] Loading state (shows spinner-like animation)
      # @param type [String] Button type attribute ("button", "submit", "reset")
      # @param icon [String, nil] Optional icon/character prefix
      # @param full_width [Boolean] Stretch to 100% width
      # @param data [Hash] Data attributes hash
      # @param html_class [String, nil] Additional CSS classes
      def initialize(
        label:,
        variant: :primary,
        size: :md,
        indicator: false,
        href: nil,
        method: nil,
        disabled: false,
        loading: false,
        type: "button",
        icon: nil,
        full_width: false,
        data: {},
        html_class: nil
      )
        @label      = label
        @variant    = variant.to_sym
        @size       = size.to_sym
        @indicator  = indicator
        @href       = href
        @method     = method
        @disabled   = disabled
        @loading    = loading
        @type       = type
        @icon       = icon
        @full_width = full_width
        @data       = data
        @html_class = html_class
      end

      def render_as_link?
        @href.present?
      end

      def button_classes
        classes = ["lcars-btn"]
        classes << VARIANT_CLASSES[@variant]
        classes << SIZE_CLASSES[@size]
        classes << "lcars-btn--indicator" if @indicator
        classes << "w-full" if @full_width
        classes << "lcars-btn--disabled" if @disabled
        classes << "lcars-btn--loading" if @loading
        classes << @html_class if @html_class
        classes.compact.join(" ")
      end

      def indicator_colour_class
        INDICATOR_COLOURS[@variant] || "bg-lcars-gray-dark"
      end

      def aria_label
        return "#{@label} (loading)" if @loading
        return "#{@label} (disabled)" if @disabled
        @label
      end

      def data_attributes
        attrs = @data.dup
        attrs[:turbo_method] = @method if @method && render_as_link?
        attrs
      end
    end
  end
end
