# frozen_string_literal: true

module MiniRails
  module Middleware
    class ShowExceptions
      def initialize(app)
        @app = app
      end

      def call(env)
        @app.call(env)
      rescue Routing::RouteSet::RoutingError, Controller::ActionNotFound, RecordNotFound
        [404, { "content-type" => "text/plain; charset=utf-8" }, ["Not Found"]]
      rescue Controller::BadRequest
        [400, { "content-type" => "text/plain; charset=utf-8" }, ["Bad Request"]]
      end
    end
  end
end
