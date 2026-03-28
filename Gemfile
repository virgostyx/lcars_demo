# Gemfile
source "https://rubygems.org"

ruby "3.3.10"

# ── Core ──────────────────────────────────────────────────────────────────
gem "rails", "~> 8.0"
gem "sqlite3", ">= 2.1"
gem "puma", ">= 5.0"
gem "propshaft"

# ── Frontend ──────────────────────────────────────────────────────────────
gem "jsbundling-rails"
gem "cssbundling-rails"
gem "turbo-rails"
gem "stimulus-rails"

# ── UI Components ─────────────────────────────────────────────────────────
gem "view_component", "~> 3.0"         # Component library
gem "lookbook", "~> 2.3"               # Component preview (dev + staging)

# ── Forms ─────────────────────────────────────────────────────────────────
gem "simple_form", "~> 5.3"            # Optional: simplifies form rendering

# ── Pagination ────────────────────────────────────────────────────────────
gem "pagy", "~> 43.4"

# ── Environment ───────────────────────────────────────────────────────────
gem "bootsnap", require: false
gem "tzinfo-data", platforms: %i[windows jruby]

group :development, :test do
  gem "dotenv-rails"
  gem "debug", platforms: %i[mri windows ruby]
  gem "rspec-rails", "~> 7.0"
  gem "factory_bot_rails"
  gem "faker"
end

group :development do
  gem "web-console"
  gem "rack-mini-profiler"
  gem "annotate"                        # Auto-annotates models with schema
end

group :test do
  gem "capybara"
  gem "selenium-webdriver"
  gem "shoulda-matchers"
end