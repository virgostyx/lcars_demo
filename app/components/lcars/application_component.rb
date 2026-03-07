# frozen_string_literal: true
# app/components/lcars/application_component.rb


module Lcars
  class ApplicationComponent < ViewComponent::Base
    # Shared helpers available to all LCARS components

    # Returns CSS class string for a given colour token
    # colour: :orange, :blue, :purple, :lilac, :red, :green
    def colour_bg_class(colour)
      {
        orange: "lcars-orange-bg",
        lilac:  "lcars-lilac-bg",
        purple: "lcars-purple-bg",
        blue:   "lcars-blue-bg",
        mariner: "lcars-mariner-bg",
        red:    "lcars-red-bg",
        green:  "lcars-green-bg",
        white:  "lcars-white-bg"
      }.fetch(colour.to_sym, "lcars-orange-bg")
    end

    def colour_text_class(colour)
      {
        orange: "lcars-orange-color",
        lilac:  "lcars-lilac-color",
        purple: "lcars-purple-color",
        blue:   "lcars-blue-color",
        red:    "lcars-red-color",
        green:  "lcars-green-color",
        white:  "lcars-white-color",
        gray:   "lcars-gray-color"
      }.fetch(colour.to_sym, "lcars-orange-color")
    end

    # Generate a random LCARS-style identifier
    def lcars_id(prefix = nil)
      id = "#{rand(100..999)}-#{rand(1000..9999)}"
      prefix ? "#{prefix}-#{id}" : id
    end

    # Safely merge additional HTML classes
    def merge_classes(*classes)
      classes.flatten.compact.reject(&:empty?).join(" ")
    end
  end
end
