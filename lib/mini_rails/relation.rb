# frozen_string_literal: true

require "forwardable"

module MiniRails
  class Relation
    include Enumerable
    extend Forwardable

    def_delegator :records, :each

    def initialize(model)
      @model = model
      @wheres = []
    end

    def initialize_copy(other)
      @wheres = @wheres.dup
      @records = nil
    end

    def spawn
      clone
    end

    def where(**args)
      spawn._where!(**args)
    end

    def _where!(**args)
      args.each do |column_name, value|
        column = @model.columns.find { it.name == column_name }
        raise StatementInvalid, "Invalid column_name: #{@model.table_name}.#{column_name}" unless column

        @wheres << Arel::Nodes::Equality.new(left: column_name, right: column.cast(value))
      end

      self
    end

    def find(id)
      where(id:).first || raise(RecordNotFound, "Couldn't find #{@model.name} with 'id'=#{id}")
    end

    def records
      @records ||= begin
        statement = Arel::Nodes::SelectStatement.new(@model.table_name, @wheres)

        @model.connection.select_all(statement).map { @model.instantiate(it) }
      end
    end

    def create(attributes = {})
      @model.create(scope_for_create.merge(attributes))
    end

    def scope_for_create
      @wheres.to_h { [it.left, it.right] }
    end
  end
end
