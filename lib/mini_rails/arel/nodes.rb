# frozen_string_literal: true

module MiniRails
  module Arel
    module Nodes
      InsertStatement = Data.define(:relation, :values)
    end
  end
end
