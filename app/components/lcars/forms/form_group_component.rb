# frozen_string_literal: true

# app/components/lcars/forms/form_group_component.rb
#
# Unified form field wrapper. Handles label, input, error, and hint text.
# Supports all LCARS-styled input types.
#
# Usage:
#   <%= render Lcars::Forms::FormGroupComponent.new(
#     f: form_object,     # ActionView form builder
#     field: :username,
#     label: "CREW DESIGNATION",
#     type: :text,
#     placeholder: "Enter name",
#     hint: "Use your full official designation",
#     required: true
#   ) %>
#
# Types: :text, :email, :password, :number, :tel, :url,
#        :textarea, :select, :checkbox, :radio, :toggle, :date, :search

module Lcars
  module Forms
    class FormGroupComponent < Lcars::ApplicationComponent
      INPUT_TYPES = %i[text email password number tel url textarea
                       select checkbox radio toggle date search].freeze

      # @param f [ActionView::Helpers::FormBuilder, nil] Rails form builder
      # @param field [Symbol] Model attribute name
      # @param label [String, nil] Field label (auto-generates from field if nil)
      # @param type [Symbol] Input type
      # @param placeholder [String, nil]
      # @param hint [String, nil] Helper text below input
      # @param required [Boolean]
      # @param disabled [Boolean]
      # @param options [Array, nil] For :select type — [[label, value], ...]
      # @param selected [Object, nil] For :select — currently selected value
      # @param include_blank [Boolean, String] For :select — blank option
      # @param checked [Boolean, nil] For :checkbox/:toggle
      # @param colour [Symbol] Colour accent (:orange, :blue, :purple)
      # @param html_class [String, nil] Additional wrapper class
      def initialize(
        f: nil,
        field:,
        label: nil,
        type: :text,
        placeholder: nil,
        hint: nil,
        required: false,
        disabled: false,
        options: nil,
        selected: nil,
        include_blank: false,
        checked: nil,
        colour: :orange,
        html_class: nil
      )
        @f            = f
        @field        = field
        @label        = label || field.to_s.humanize.upcase
        @type         = type.to_sym
        @placeholder  = placeholder
        @hint         = hint
        @required     = required
        @disabled     = disabled
        @options      = options
        @selected     = selected
        @include_blank = include_blank
        @checked      = checked
        @colour       = colour.to_sym
        @html_class   = html_class
      end

      def field_id
        @f ? "#{@f.object_name}_#{@field}" : @field.to_s
      end

      def has_errors?
        @f&.object&.errors&.key?(@field)
      end

      def error_messages
        @f&.object&.errors&.full_messages_for(@field) || []
      end

      def input_classes
        classes = []
        case @type
        when :textarea then classes << "lcars-input lcars-textarea"
        when :select   then classes << "lcars-select"
        when :checkbox then classes << "lcars-checkbox"
        when :radio    then classes << "lcars-radio"
        when :toggle   then classes << "lcars-toggle"
        else                classes << "lcars-input"
        end
        classes << "lcars-input--error" if has_errors?
        classes.join(" ")
      end

      def inline_input?
        %i[checkbox radio toggle].include?(@type)
      end

      def label_colour_class
        case @colour
        when :blue   then "lcars-blue-color"
        when :purple then "lcars-lilac-color"
        when :green  then "lcars-green-color"
        else              "lcars-blue-color"  # default
        end
      end
    end
  end
end
