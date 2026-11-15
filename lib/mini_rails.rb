# frozen_string_literal: true

require_relative "mini_rails/application"
require_relative "mini_rails/middleware/logger"

module MiniRails
  def self.application
    @application ||= Application.application_class.new
  end
end
