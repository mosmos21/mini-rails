# frozen_string_literal: true

module MiniRack
end
MiniRack::BUILDER_TOP_LEVEL_BINDING = -> (builder) { builder.instance_eval { binding } }

module MiniRack
  class Builder
    def self.parse_config(path = "config.ru")
      file = File.read(path)

      new.tap { eval(file, BUILDER_TOP_LEVEL_BINDING.call(it), path) }
    end

    def initialize(&block)
      @middlewares = []

      instance_eval(&block) if block_given?
    end

    def use(middleware, ...)
      @middlewares << proc { middleware.new(it, ...) }
    end

    def run(app)
      @app = app
    end

    def to_app
      @middlewares.reverse.reduce(@app) { |app, middleware| middleware.call(app) }
    end
  end
end
