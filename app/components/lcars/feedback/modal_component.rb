# frozen_string_literal: true

# app/components/lcars/feedback/modal_component.rb
#
# LCARS-styled modal dialog.
#
# Usage:
#   <%= render Lcars::Feedback::ModalComponent.new(
#     id: "confirm-action",
#     title: "CONFIRM COMMAND",
#     colour: :orange,
#     size: :md
#   ) do |modal| %>
#     <% modal.with_body do %>
#       <p>Are you sure you want to initiate the self-destruct sequence?</p>
#     <% end %>
#     <% modal.with_footer do %>
#       <%= render Lcars::Forms::ButtonComponent.new(label: "CONFIRM", variant: :danger) %>
#       <%= render Lcars::Forms::ButtonComponent.new(label: "CANCEL", variant: :ghost) %>
#     <% end %>
#   <% end %>

module Lcars
  module Feedback
    class ModalComponent < Lcars::ApplicationComponent
      renders_one :body
      renders_one :footer

      COLOURS = %i[orange blue purple red green].freeze

      HEADER_COLOUR_CLASSES = {
        orange: "lcars-orange-bg",
        blue:   "lcars-blue-bg",
        purple: "lcars-lilac-bg",
        red:    "lcars-red-bg",
        green:  "lcars-green-bg"
      }.freeze

      SIDEBAR_COLOUR_CLASSES = {
        orange: "lcars-lilac-bg",
        blue:   "lcars-purple-bg",
        purple: "lcars-blue-bg",
        red:    "lcars-orange-bg",
        green:  "lcars-blue-bg"
      }.freeze

      SIZE_CLASSES = {
        sm: "max-w-sm",
        md: "max-w-lg",
        lg: "max-w-2xl",
        xl: "max-w-4xl",
        full: "max-w-full mx-4"
      }.freeze

      def initialize(
        id:,
        title: "LCARS DIALOG",
        colour: :orange,
        size: :md,
        dismissible: true
      )
        @id          = id
        @title       = title
        @colour      = colour.to_sym
        @size        = size.to_sym
        @dismissible = dismissible
      end

      def modal_size_class
        SIZE_CLASSES[@size] || SIZE_CLASSES[:md]
      end

      def header_colour_class
        HEADER_COLOUR_CLASSES[@colour]
      end

      def sidebar_colour_class
        SIDEBAR_COLOUR_CLASSES[@colour]
      end
    end
  end
end
