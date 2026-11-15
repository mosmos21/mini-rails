# frozen_string_literal: true

module MiniRails
  module Command
    class MiddlewareCommand < Base
      def perform
        require APP_PATH

        MiniRails.configuration.middleware.each do |klass, _|
          puts "use #{klass}"
        end
        puts "run #{MiniRails.application.class.name}.routes"
      end
    end
  end
end
