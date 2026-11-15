# frozen_string_literal: true

module MiniRails
  module Command
    class RoutesCommand < Base
      HEADER = ["Verb", "URI Pattern", "Controller#Action"]

      def perform
        require APP_PATH

        rows = MiniRails.application.routes.map { [it.http_method, it.path, it.to] }
        table = [HEADER] + rows
        width = table.map { it.map(&:size) }.transpose.map(&:max)

        table.map { it.zip(width) }
             .map { it.map { |s, w| s.ljust(w) }.join(" ").rstrip }
             .each { puts it }
      end
    end
  end
end
