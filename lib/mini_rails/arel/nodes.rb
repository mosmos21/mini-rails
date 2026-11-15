# frozen_string_literal: true

module MiniRails
  module Arel
    module Nodes
      InsertStatement = Data.define(:relation, :values)
      SelectStatement = Data.define(:relation, :wheres)
      Equality = Data.define(:left, :right)
    end
  end
end
