# frozen_string_literal: true

module MiniRails
  module Middleware
    class ShowExceptions
      def initialize(app)
        @app = app
      end

      def call(env)
        @app.call(env)
      rescue Routing::RouteSet::RoutingError
        [404, { "content-type" => "text/plain; charset=utf-8" }, ["Not Found"]]
      end
    end
  end
end
