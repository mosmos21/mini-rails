# frozen_string_literal: true

require_relative "config/middleware_stack"

module MiniRails
  class Config
    def middleware
      @middleware ||= MiddlewareStack.new do
        use Middleware::MethodOverride
        use Middleware::Logger
        use Middleware::ShowExceptions
      end
    end
  end
end
