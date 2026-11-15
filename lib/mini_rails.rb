# frozen_string_literal: true

require_relative "mini_rails/inflector"
require_relative "mini_rails/core_ext/string/inflections"
require_relative "mini_rails/autoloader"
require_relative "mini_rails/application"
require_relative "mini_rails/middleware/logger"
require_relative "mini_rails/middleware/method_override"
require_relative "mini_rails/middleware/show_exceptions"
require_relative "mini_rails/routing/route_set"
require_relative "mini_rails/safe_buffer"
require_relative "mini_rails/template"
require_relative "mini_rails/controller"
require_relative "mini_rails/response"
require_relative "mini_rails/reflection"
require_relative "mini_rails/relation"
require_relative "mini_rails/model"
require_relative "mini_rails/errors"
require_relative "mini_rails/arel/nodes"
require_relative "mini_rails/connection_adapters/column"
require_relative "mini_rails/connection_adapters/pstore_adapter"
require_relative "mini_rails/schema"

module MiniRails
  def self.application
    @application ||= Application.application_class.new
  end

  def self.configuration
    application.class.config
  end

  def self.autoloader
    @autoloader ||= Autoloader.new
  end
end
