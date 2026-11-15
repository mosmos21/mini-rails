# frozen_string_literal: true

module MiniRails
  class Model
    def self.table_name
      name.underscore.pluralize
    end

    def self.connection
      return Model.connection unless equal?(Model)

      @connection ||= ConnectionAdapters::PStoreAdapter.new(
        File.join(MiniRails.application.class.root, "storage", "database.pstore")
      )
    end

    def self.columns
      @columns ||= connection.columns(table_name)
    end
  end
end
