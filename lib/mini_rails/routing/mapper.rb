# frozen_string_literal: true

module MiniRails
  module Routing
    class Mapper
      class Mapping
        attr_reader :http_method, :path, :path_regexp, :defaults

        def initialize(http_method:, path:, to:)
          @http_method = http_method
          @path = path
          @path_regexp = build_path_regexp(@path)

          controller, action = to.split("#")
          @defaults = { controller:, action: }
        end

        def to
          "#{defaults[:controller]}##{defaults[:action]}"
        end

        def match(env)
          return if env["REQUEST_METHOD"] != @http_method

          @path_regexp.match(env["PATH_INFO"])
        end

        private

        def build_path_regexp(path)
          pattern = path.split("/")
                        .map { it.start_with?(":") ? "(?<#{it[1..]}>[^\/]+)" : it }
                        .join("\/")

          /\A#{pattern}\z/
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

      def patch(path, to:)
        map_method("PATCH", path:, to:)
      end

      private

      def map_method(http_method, **options)
        mapping = Mapping.new(http_method:, **options)

        @route_set.add_route(mapping)
      end
    end
  end
end
