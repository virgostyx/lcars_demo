# frozen_string_literal: true

# app/components/lcars/display/table_component.rb
#
# LCARS-styled data table with support for:
#   - Sortable columns
#   - Status cells (coloured indicators)
#   - Numeric cells (monospace, right-aligned)
#   - Row actions (button group per row)
#   - Empty state
#
# Usage:
#   <%= render Lcars::Display::TableComponent.new(
#     columns: [
#       { key: :name,   label: "CREW MEMBER",   sortable: true },
#       { key: :rank,   label: "RANK" },
#       { key: :status, label: "STATUS",  type: :status },
#       { key: :stardate, label: "STARDATE", type: :numeric },
#     ],
#     rows: @crew_members,
#     current_sort: params[:sort],
#     current_direction: params[:direction],
#     empty_message: "NO CREW MEMBERS ON RECORD",
#     row_actions: true
#   ) do |table| %>
#     <% table.with_row_actions do |row| %>
#       <%= render Lcars::Forms::ButtonComponent.new(label: "VIEW", variant: :secondary, size: :sm) %>
#     <% end %>
#   <% end %>

module Lcars
  module Display
    class TableComponent < Lcars::ApplicationComponent
      # Column type definitions
      COLUMN_TYPES = %i[text numeric status badge].freeze

      STATUS_COLOURS = {
        online:    "lcars-badge--green",
        offline:   "lcars-badge--ghost",
        warning:   "lcars-badge--orange",
        danger:    "lcars-badge--red",
        active:    "lcars-badge--blue",
        inactive:  "lcars-badge--ghost",
        pending:   "lcars-badge--purple"
      }.freeze

      # @param columns [Array<Hash>] Column definitions:
      #   { key:, label:, sortable: false, type: :text, width: nil }
      # @param rows [Array, ActiveRecord::Relation] Data rows
      # @param current_sort [String, nil] Currently sorted column key
      # @param current_direction [String] "asc" or "desc"
      # @param sort_url_param [Symbol] URL param name for sort column
      # @param direction_url_param [Symbol] URL param name for direction
      # @param empty_message [String] Shown when rows is empty
      # @param row_actions [Boolean] Whether rows have action buttons
      # @param striped [Boolean] Alternate row colours
      # @param compact [Boolean] Reduced cell padding
      def initialize(
        columns:,
        rows:,
        current_sort: nil,
        current_direction: "asc",
        sort_url_param: :sort,
        direction_url_param: :direction,
        empty_message: "NO DATA ON RECORD",
        row_actions: false,
        striped: true,
        compact: false
      )
        @columns            = columns
        @rows               = rows
        @current_sort       = current_sort.to_s
        @current_direction  = current_direction.to_s
        @sort_url_param     = sort_url_param
        @direction_url_param = direction_url_param
        @empty_message      = empty_message
        @row_actions        = row_actions
        @striped            = striped
        @compact            = compact
      end

      def table_classes
        classes = ["lcars-table"]
        classes << "lcars-table--compact" if @compact
        classes.join(" ")
      end

      def header_classes(column)
        classes = []
        classes << "lcars-sortable" if column[:sortable]
        if column[:sortable] && @current_sort == column[:key].to_s
          classes << (@current_direction == "asc" ? "lcars-sorted-asc" : "lcars-sorted-desc")
        end
        classes.join(" ")
      end

      def cell_classes(column)
        case column[:type]&.to_sym
        when :numeric then "lcars-td--numeric"
        when :status  then "lcars-td--status"
        else nil
        end
      end

      def sort_direction_for(column)
        return "asc" unless column[:sortable]
        return "asc" unless @current_sort == column[:key].to_s
        @current_direction == "asc" ? "desc" : "asc"
      end

      def cell_value(row, column)
        key = column[:key]
        row.respond_to?(key) ? row.public_send(key) : row[key]
      end

      def status_badge_class(value)
        STATUS_COLOURS[value.to_s.downcase.to_sym] || "lcars-badge--ghost"
      end

      def empty?
        @rows.blank?
      end

      def column_count
        @columns.size + (@row_actions ? 1 : 0)
      end
    end
  end
end
