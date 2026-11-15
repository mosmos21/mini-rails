# frozen_string_literal: true

module MiniRails
  class Schema
    class TableDefinition
      ColumnDefinition = Data.define(:name, :type)

      attr_reader :name, :columns

      def initialize(name, &block)
        @name = name
        @columns = [ColumnDefinition.new(name: :id, type: :integer)]

        block.call(self) if block_given?
      end

      def integer(name)
        @columns << ColumnDefinition.new(name:, type: :integer)
      end

      def string(name)
        @columns << ColumnDefinition.new(name:, type: :string)
      end

      def boolean(name)
        @columns << ColumnDefinition.new(name:, type: :boolean)
      end
    end

    def self.define(&block)
      new.define(&block)
    end

    def initialize
      @connection = Model.connection
    end

    def define(&block)
      instance_eval(&block)
    end

    def create_table(table_name, &block)
      @connection.create_table(TableDefinition.new(table_name, &block))
    end
  end
end
