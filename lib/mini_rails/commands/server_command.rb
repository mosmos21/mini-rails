# frozen_string_literal: true

require "optparse"

module MiniRails
  module Command
    class ServerCommand < Base
      def perform
        require_relative "../../mini_rackup"

        MiniRackup::Server.new(**server_options).start
      rescue LoadError
        warn "Could not find server '#{server_options[:server]}'"
        exit 1
      end

      private

      def server_options
        @server_options ||= begin
          options = { config: File.join(File.dirname(APP_PATH, 2), "config.ru"), Host: "localhost", Port: 3000 }

          OptionParser.new do |parser|
            parser.on("-u", "--using SERVER") { options[:server] = it }
            parser.on("-p", "--port PORT", Integer) { options[:Port] = it }
          end.parse!(@args)

          options
        end
      end
    end
  end
end
