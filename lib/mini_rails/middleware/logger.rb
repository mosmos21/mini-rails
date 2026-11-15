# frozen_string_literal: true

module MiniRails
  module Middleware
    class Logger
      def initialize(app)
        @app = app
      end

      def call(env)
        start_time = Process.clock_gettime(Process::CLOCK_MONOTONIC, :float_millisecond)

        path_info = env["PATH_INFO"]
        path_info += "?#{env["QUERY_STRING"]}" unless env["QUERY_STRING"].empty?
        puts "Started #{env["REQUEST_METHOD"]} \"#{path_info}\""

        @app.call(env).tap do |status, _headers, _body|
          end_time = Process.clock_gettime(Process::CLOCK_MONOTONIC, :float_millisecond)
          process_time = "%.1f" % (end_time - start_time)

          puts "Completed #{status} in #{process_time}ms"
        end
      end
    end
  end
end
