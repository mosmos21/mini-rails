require_relative "lib/middleware/x_todo_app_header"

use TodoApp::Middleware::XTodoAppHeader
run ->(env) { [200, { "content-type" => "text/plain" }, ["Hello, #{env["PATH_INFO"]}"]] }
