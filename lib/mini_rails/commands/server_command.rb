# frozen_string_literal: true

module MiniRails
  module Command
    class ServerCommand < Base
      def perform
        require_relative "../../mini_rack"
        require_relative "../../kitty"

        builder = MiniRack::Builder.parse_config(File.join(File.dirname(APP_PATH, 2), "config.ru"))

        Kitty::Server.new("localhost", 3000, builder.to_app).run
      end
    end
  end
end
