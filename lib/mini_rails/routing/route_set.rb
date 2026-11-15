# frozen_string_literal: true

require_relative "mapper"

module MiniRails
  module Routing
    class RouteSet
      def initialize
        @routes = []
      end

      def draw(&block)
        @routes.clear

        Mapper.new(route_set: self).instance_exec(&block)
      end

      def add_route(mapping)
        @routes << mapping
      end

      def call(env)
        route = @routes.find { it.http_method == env["REQUEST_METHOD"] && it.path == env["PATH_INFO"] }
        return [404, { "content-type" => "text/plain" }, ["Not Found"]] unless route

        [200, { "content-type" => "text/plain" }, [route.defaults.inspect]]
      end
    end
  end
end
