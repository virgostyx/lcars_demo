# frozen_string_literal: true

# app/components/lcars/navigation/nav_component.rb
#
# Sidebar navigation renderer. Accepts a grouped item structure
# and renders LCARS-styled nav items with coloured indicator strips.
#
# Usage:
#   <%= render Lcars::Navigation::NavComponent.new(
#     groups: [
#       {
#         label: "OPERATIONS",
#         items: [
#           { label: "Dashboard",  path: root_path,     icon: "◈" },
#           { label: "Crew",       path: crew_path,     icon: "▣" },
#           { label: "Missions",   path: missions_path, icon: "◉", badge: 3 },
#         ]
#       },
#       {
#         label: "SYSTEMS",
#         items: [
#           { label: "Settings",   path: settings_path, icon: "⚙" },
#           { label: "Logs",       path: logs_path,     icon: "≡" },
#         ]
#       }
#     ],
#     current_path: request.path
#   ) %>

module Lcars
  module Navigation
    class NavComponent < Lcars::ApplicationComponent
      # @param groups [Array<Hash>] Navigation groups:
      #   { label:, items: [{ label:, path:, icon: nil, badge: nil, colour: nil }] }
      # @param current_path [String] Current request path for active detection
      # @param show_icons [Boolean] Whether to show item icons
      def initialize(groups:, current_path: nil, show_icons: true)
        @groups       = groups
        @current_path = current_path
        @show_icons   = show_icons
      end

      def active?(item)
        return false unless @current_path
        # Exact match, or current path starts with item path (for nested routes)
        @current_path == item[:path] ||
          (item[:path] != "/" && @current_path.start_with?(item[:path].to_s))
      end

      def item_classes(item)
        classes = ["lcars-nav-item"]
        classes << "lcars-nav-item--active" if active?(item)
        classes.join(" ")
      end
    end
  end
end
