# frozen_string_literal: true

module MiniRails
  module Routing
    class Mapper
      class Mapping
        attr_reader :http_method, :path, :defaults

        def initialize(http_method:, path:, to:)
          @http_method = http_method
          @path = path

          controller, action = to.split("#")
          @defaults = { controller:, action: }
        end
      end

      def initialize(route_set:, scope: nil)
        @route_set = route_set
        @scope = scope
      end

      def get(path, to:)
        map_method("GET", path:, to:)
      end

      def post(path, to:)
        map_method("POST", path:, to:)
      end

      private

      def map_method(http_method, **options)
        mapping = Mapping.new(http_method:, **options)

        @route_set.add_route(mapping)
      end
    end
  end
end
