require_relative "config/application"

use TodoApp::Middleware::XTodoAppHeader
run MiniRails.application
