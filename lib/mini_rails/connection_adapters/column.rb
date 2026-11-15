# frozen_string_literal: true

module MiniRails
  module ConnectionAdapters
    Column = Data.define(:name, :type) do
      def cast(value)
        return value if value.nil?

        case type
        when :string
          value.to_s
        when :integer
          Integer(value, exception: false)
        when :boolean
          [true, false].include?(value) ? value : value == "true"
        else
          raise StatementInvalid, "Unknown type: #{type}"
        end
      end
    end
  end
end
