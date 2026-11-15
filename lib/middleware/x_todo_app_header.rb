# frozen_string_literal: true

module TodoApp
  module Middleware
    class XTodoAppHeader
      def initialize(app)
        @app = app
      end

      def call(env)
        @app.call(env).tap do |_status, headers, _body|
          headers["x-todo-app"] = "1"
        end
      end
    end
  end
end
