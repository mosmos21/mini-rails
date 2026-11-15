# frozen_string_literal: true

require_relative "../lib/mini_rails"
require_relative "../lib/middleware/x_todo_app_header"
require_relative "../app/controllers/todos_controller"
require_relative "../app/models/todo"

module TodoApp
  class Application < MiniRails::Application
    config.middleware.use TodoApp::Middleware::XTodoAppHeader
  end
end

MiniRails.application.initialize!
