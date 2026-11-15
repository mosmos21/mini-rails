# frozen_string_literal: true

module MiniRails
  class Model
    def self.connection
      return Model.connection unless equal?(Model)

      @connection ||= ConnectionAdapters::PStoreAdapter.new(
        File.join(MiniRails.application.class.root, "storage", "database.pstore")
      )
    end
  end
end
