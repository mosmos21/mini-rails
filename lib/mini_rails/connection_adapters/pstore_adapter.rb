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
    end
  end
end
