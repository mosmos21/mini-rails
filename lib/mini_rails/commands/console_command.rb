# frozen_string_literal: true

module MiniRails
  module Command
    class ConsoleCommand < Base
      def perform
        require "irb"
        require APP_PATH

        ARGV.clear
        IRB.start
      end
    end
  end
end
