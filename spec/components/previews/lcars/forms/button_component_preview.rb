# frozen_string_literal: true

# spec/components/previews/lcars/forms/button_component_preview.rb
# @label Buttons
# @logical_path lcars/forms

class Lcars::Forms::ButtonComponentPreview < ViewComponent::Preview
  # @!group Variants

  # Primary — main call-to-action
  def primary
    render Lcars::Forms::ButtonComponent.new(label: "CONFIRM", variant: :primary)
  end

  # Secondary — informational action
  def secondary
    render Lcars::Forms::ButtonComponent.new(label: "SCAN SECTOR", variant: :secondary)
  end

  # Danger — destructive action
  def danger
    render Lcars::Forms::ButtonComponent.new(label: "INITIATE", variant: :danger)
  end

  # Warning — caution required
  def warning
    render Lcars::Forms::ButtonComponent.new(label: "CAUTION", variant: :warning)
  end

  # Success — positive action
  def success
    render Lcars::Forms::ButtonComponent.new(label: "ONLINE", variant: :success)
  end

  # Chrome — structural navigation
  def chrome
    render Lcars::Forms::ButtonComponent.new(label: "SYSTEMS", variant: :chrome)
  end

  # Ghost — tertiary/cancel
  def ghost
    render Lcars::Forms::ButtonComponent.new(label: "CANCEL", variant: :ghost)
  end

  # @!endgroup

  # @!group Sizes

  # Small
  def small
    render Lcars::Forms::ButtonComponent.new(label: "SCAN", variant: :primary, size: :sm)
  end

  # Medium (default)
  def medium
    render Lcars::Forms::ButtonComponent.new(label: "CONFIRM", variant: :primary, size: :md)
  end

  # Large
  def large
    render Lcars::Forms::ButtonComponent.new(label: "WARP JUMP", variant: :primary, size: :lg)
  end

  # @!endgroup

  # With indicator block (authentic LCARS style)
  # @param label text "Button label"
  # @param variant select { choices: [primary, secondary, danger, success] }
  def with_indicator(label: "ENGAGE WARP", variant: :primary)
    render Lcars::Forms::ButtonComponent.new(
      label: label,
      variant: variant.to_sym,
      indicator: true,
      size: :md
    )
  end

  # Loading state
  def loading
    render Lcars::Forms::ButtonComponent.new(label: "PROCESSING", variant: :secondary, loading: true)
  end

  # Disabled state
  def disabled
    render Lcars::Forms::ButtonComponent.new(label: "OFFLINE", variant: :primary, disabled: true)
  end
end
