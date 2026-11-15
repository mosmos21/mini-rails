# frozen_string_literal: true

require_relative "mapper"

module MiniRails
  module Routing
    class RouteSet
      class RoutingError < StandardError; end

      include Enumerable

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

      def each(&block)
        @routes.each(&block)
      end

      def call(env)
        env["PATH_INFO"] = normalize_path(env["PATH_INFO"])

        @routes.each do |route|
          match = route.match(env)
          next unless match

          path_parameters = match.named_captures.transform_keys(&:to_sym)
          env["mini_rails.request.path_parameters"] = path_parameters

          return [200, { "content-type" => "text/plain" }, ["#{route.defaults.inspect} #{path_parameters.inspect}"]]
        end

        raise RoutingError
      end

      private

      def normalize_path(path)
        path == "/" ? path : path.sub(%r{/+\z}, "")
      end
    end
  end
end
