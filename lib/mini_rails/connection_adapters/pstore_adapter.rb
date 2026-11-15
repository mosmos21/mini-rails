# frozen_string_literal: true

require "fileutils"
require "pstore"

module MiniRails
  module ConnectionAdapters
    class PStoreAdapter
      def initialize(path)
        FileUtils.mkdir_p(File.dirname(path))
        @store = PStore.new(path)
      end

      def create_table(table_definition)
        @store.transaction do
          name = table_definition.name.to_s
          @store[:tables] ||= {}
          @store[:sequences] ||= {}
          @store[:tables][name] = table_definition.columns.map(&:to_h)
          @store[:sequences][name] = 0
          @store[name] = {}
        end
      end

      def columns(table_name)
        @store.transaction(true) do
          name = table_name.to_s
          find_table(name)

          @store[:tables][name].map { Column.new(**it) }
        end
      end

      def insert(statement)
        @store.transaction do
          name = statement.relation.to_s
          table = find_table(name)
          id = @store[:sequences][name] + 1

          table[id] = statement.values.merge({ id: })
          @store[:sequences][name] = id

          id
        end
      end

      private

      def find_table(name)
        if @store[:tables].nil? || @store[:tables][name].nil?
          raise StatementInvalid, "Could not find table '#{name}'"
        end

        @store[name]
      end
    end
  end
end
