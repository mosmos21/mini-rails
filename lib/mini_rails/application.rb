# frozen_string_literal: true

require_relative "middleware/logger"
require_relative "config"

module MiniRails
  class Application
    class << self
      attr_accessor :called_from
    end

    def self.inherited(subclass)
      super

      @subclass = subclass
      subclass.called_from = File.dirname(caller_locations(1, 1).first.absolute_path)
    end

    def self.root
      @root ||= begin
        dir = called_from
        dir = File.dirname(dir) until File.exist?(File.join(dir, "config.ru")) || dir == File.dirname(dir)
        raise "Could not find config.ru from #{called_from}" unless File.exist?(File.join(dir, "config.ru"))

        dir
      end
    end

    def self.application_class
      @subclass || self
    end

    def self.config
      @config ||= Config.new
    end

    def initialize!
      endpoint = ->(env) { [200, { "content-type" => "text/plain" }, ["Hello from #{self.class.name}"]] }
      @app = self.class.config.middleware.build(endpoint)

      @initialized = true
    end

    def call(env)
      initialize! unless @initialized

      @app.call(env)
    end
  end
end
