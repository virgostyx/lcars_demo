# frozen_string_literal: true

# config/initializers/pagy.rb
require "pagy/extras/bootstrap"   # We'll override the styles

Pagy::DEFAULT[:items]       = 25   # Default items per page
Pagy::DEFAULT[:size]        = [1, 4, 4, 1]
Pagy::DEFAULT[:overflow]    = :last_page