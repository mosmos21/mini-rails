# frozen_string_literal: true

module MiniRackup
  module Handler
    @handlers = {}

    def self.register(name, klass)
      @handlers[name.to_sym] = klass
    end

    def self.get(name)
      name = name.to_sym
      return @handlers[name] if @handlers.key?(name)

      require_relative "handler/#{name}"
      @handlers[name]
    end

    def self.default
      get(:kitty)
    end
  end
end
