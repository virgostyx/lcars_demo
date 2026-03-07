# spec/rails_helper.rb
require "spec_helper"
ENV["RAILS_ENV"] ||= "test"
require_relative "../config/environment"
require "rspec/rails"
require "capybara/rspec"
require "view_component/test_helpers"
require "view_component/system_test_helpers"

RSpec.configure do |config|
  config.include ViewComponent::TestHelpers,   type: :component
  config.include ViewComponent::SystemTestHelpers, type: :system
  config.include Rails.application.routes.url_helpers, type: :component

  config.fixture_path = "#{::Rails.root}/spec/fixtures"
  config.use_transactional_fixtures = true
  config.infer_spec_type_from_file_location!
  config.filter_rails_from_backtrace!
end