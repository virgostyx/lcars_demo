# frozen_string_literal: true

# config/initializers/simple_form.rb
SimpleForm.setup do |config|
  # LCARS wrapper — overrides default Bootstrap wrapper
  config.wrappers :lcars, tag: :div, class: "lcars-form-group",
                  error_class: "lcars-form-group--error" do |b|

    b.use :html5
    b.use :placeholder
    b.optional :maxlength
    b.optional :minlength
    b.optional :pattern
    b.optional :min_max
    b.optional :readonly

    b.use :label, class: "lcars-label"

    b.use :input, class: "lcars-input",
          error_class: "lcars-input--error"

    b.use :hint,  wrap_with: { tag: :p, class: "section-label lcars-gray-color" }
    b.use :error, wrap_with: { tag: :p, class: "lcars-field-error", role: "alert" }
  end

  # Checkbox wrapper
  config.wrappers :lcars_checkbox, tag: :div, class: "lcars-form-group" do |b|
    b.use :html5
    b.wrapper tag: :label, class: "lcars-checkbox-wrapper" do |ba|
      ba.use :input, class: "lcars-checkbox"
      ba.use :label_text
    end
    b.use :hint,  wrap_with: { tag: :p, class: "section-label lcars-gray-color" }
    b.use :error, wrap_with: { tag: :p, class: "lcars-field-error", role: "alert" }
  end

  # Default wrapper
  config.default_wrapper = :lcars

  # Input classes
  config.input_class       = "lcars-input"
  config.label_class       = "lcars-label"
  config.error_notification_class = "lcars-alert lcars-alert--danger"
  config.button_class      = "lcars-btn lcars-btn--primary"

  config.browser_validations = false
end