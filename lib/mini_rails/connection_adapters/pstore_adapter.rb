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

      def update(statement)
        @store.transaction do
          name = statement.relation.to_s
          table = find_table(name)
          conditions = statement.wheres.map { build_condition(it) }

          records = table.select { |_id, row| conditions.all? { it.call(row) } }
          records.each { |id, row| table[id] = row.merge(statement.values) }

          records.size
        end
      end

      def select_all(statement)
        @store.transaction(true) do
          table = find_table(statement.relation.to_s)
          conditions = statement.wheres.map { build_condition(it) }

          table.values.select { |row| conditions.all? { it.call(row) } }
        end
      end

      private

      def find_table(name)
        if @store[:tables].nil? || @store[:tables][name].nil?
          raise StatementInvalid, "Could not find table '#{name}'"
        end

        @store[name]
      end

      def build_condition(node)
        case node
        when Arel::Nodes::Equality
          -> (row) { row[node.left] == node.right }
        else
          raise StatementInvalid, "Unsupported node: #{node.class}"
        end
      end
    end
  end
end
