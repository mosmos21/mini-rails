# frozen_string_literal: true

require_relative "../../mini_rack/builder"

module MiniRails
  class Config
    class MiddlewareStack
      include Enumerable
      def initialize(&block)
        @middlewares = []

        instance_exec(&block) if block_given?
      end

      def each(&block)
        @middlewares.each(&block)
      end

      def use(klass, *args)
        @middlewares << [klass, args]
      end

      def build(app)
        builder = MiniRack::Builder.new
        @middlewares.each { |klass, args| builder.use(klass, *args) }

        builder.run app

        builder.to_app
      end
    end
  end
end
