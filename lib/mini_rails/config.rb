# frozen_string_literal: true

require_relative "config/middleware_stack"

module MiniRails
  class Config
    def middleware
      @middleware ||= MiddlewareStack.new do
        use Middleware::Logger
      end
    end
  end
end
