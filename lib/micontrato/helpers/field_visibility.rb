# frozen_string_literal: true

module Micontrato
  module Helpers
    # Which cover rows a document leaves out: the ones the template hides (`is_hidden`) and the
    # ones it drops when they have nothing to say (`hide_when_blank`). Included by FieldHelper,
    # whose readers it uses (resolve_display_path, template_field?).
    module FieldVisibility
      EMPTY_VALUE_PLACEHOLDER = "N/A"

      # A row the template asks to drop when its value is blank (`hide_when_blank`, e.g.
      # rentas adelantadas when none were requested) hides like an `is_hidden` one.
      def field_hidden?(field, value)
        return true if field["is_hidden"]

        field["hide_when_blank"] && empty_value?(value)
      end

      # What a document has nothing to say about: a blank value, a zero amount (a maintenance
      # fee the form stores as 0) and the "N/A" the form stores for no services.
      def empty_value?(value)
        return value.zero? if value.is_a?(Numeric)

        value.blank? || value.to_s.strip.casecmp?(EMPTY_VALUE_PLACEHOLDER)
      end

      # The printed row: hidden by its formatted text, or by the value behind it (a zero
      # amount prints as "$0 MXN (CERO PESOS...)", which is not blank).
      def cover_field_hidden?(field, formatted_value, mica_rent)
        return true if field_hidden?(field, formatted_value)
        return false unless field["hide_when_blank"] && resolvable_display_path?(field)

        empty_value?(resolve_display_path(mica_rent, field["display_value"]))
      rescue StandardError
        false
      end

      # A plain reader path: not a fixed text nor a display template.
      def resolvable_display_path?(field)
        field["is_dynamic"] && !template_field?(field) && field["display_value"].present?
      end
    end
  end
end
