# frozen_string_literal: true

require_relative "../mini_rack"
require_relative "handler"

module MiniRackup
  class Server
    def initialize(**options)
      @options = options
    end

    def start
      server.run(app, **@options)
    end

    def app
      @app ||= MiniRack::Builder.parse_config(@options[:config]).to_app
    end

    def server
      @server ||= @options[:server] ? Handler.get(@options[:server]) : Handler.default
    end
  end
end
