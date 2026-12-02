# frozen_string_literal: true

require_relative "../../kitty"

module MiniRackup
  module Handler
    module Kitty
      def self.run(app, **options)
        ::Kitty::Server.new(options[:Host], options[:Port], app).run
      end
    end

    register :kitty, Kitty
  end
end
