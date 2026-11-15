# frozen_string_literal: true

require_relative "mini_rails/application"

module MiniRails
  def self.application
    @application ||= Application.application_class.new
  end
end
