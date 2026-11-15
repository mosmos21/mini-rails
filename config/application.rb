# frozen_string_literal: true

require_relative "../lib/mini_rails"
require_relative "../lib/middleware/x_todo_app_header"

module TodoApp
  class Application < MiniRails::Application
  end
end

MiniRails.application.initialize!
