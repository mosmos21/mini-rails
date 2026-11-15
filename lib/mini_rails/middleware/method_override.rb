# frozen_string_literal: true

require "uri"

module MiniRails
  module Middleware
    class MethodOverride
      METHOD_OVERRIDE_PARAM_KEY = "_method"
      ALLOWED_OVERRIDES = %w[PATCH PUT DELETE]

      def initialize(app)
        @app = app
      end

      def call(env)
        if env["REQUEST_METHOD"] == "POST" && (method = method_override(env))
          env["REQUEST_METHOD"] = method
        end

        @app.call(env)
      end

      private

      def method_override(env)
        input = env["rack.input"]
        return unless input && env["CONTENT_TYPE"]&.start_with?("application/x-www-form-urlencoded")

        body = input.read
        input.rewind

        method = URI.decode_www_form(body).to_h[METHOD_OVERRIDE_PARAM_KEY]&.upcase
        method if ALLOWED_OVERRIDES.include?(method)
      rescue ArgumentError
        env["rack.errors"].puts "Invalid or incomplete POST params"
      end
    end
  end
end
