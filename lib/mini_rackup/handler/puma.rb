# frozen_string_literal: true

require "puma"
require "puma/server"

module MiniRackup
  module Handler
    module Puma
      def self.run(app, **options)
        server = ::Puma::Server.new(app)
        server.add_tcp_listener(options[:Host], options[:Port])
        server.run.join
      end
    end

    register :puma, Puma
  end
end
