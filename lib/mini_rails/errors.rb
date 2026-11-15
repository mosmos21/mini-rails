# frozen_string_literal: true

module MiniRails
  class ModelError < StandardError; end
  class StatementInvalid < ModelError; end
  class UnknownAttributeError < ModelError; end
end
