# frozen_string_literal: true

require_relative "middleware/logger"
require_relative "config"
require_relative "routing/route_set"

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

    def routes
      @routes ||= Routing::RouteSet.new
    end

    def initialize!
      %w[controllers models].each { MiniRails.autoloader.push_dir(File.join(self.class.root, "app", it)) }
      MiniRails.autoloader.setup

      load File.join(self.class.root, "config", "routes.rb")
      @app = self.class.config.middleware.build(routes)

      @initialized = true
    end

    def call(env)
      initialize! unless @initialized

      @app.call(env)
    end
  end
end
