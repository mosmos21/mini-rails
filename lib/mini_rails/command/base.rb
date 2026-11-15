# frozen_string_literal: true

module MiniRails
  module Command
    class Base
      def self.namespace
        name.split("::").last.delete_suffix("Command").underscore
      end

      def self.perform(args)
        new(args).perform
      end

      def initialize(args)
        @args = args
      end
    end
  end
end
