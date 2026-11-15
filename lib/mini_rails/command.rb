# frozen_string_literal: true

require_relative "inflector"
require_relative "core_ext/string/inflections"
require_relative "command/base"

module MiniRails
  module Command
    def self.invoke(namespace, args)
      if (command = find_by_namespace(namespace))
        command.perform(args)
      else
        warn "Usage: bin/rails COMMAND"
        exit 1
      end
    end

    def self.find_by_namespace(namespace)
      path = File.join(__dir__, "commands", "#{namespace}_command.rb")
      return unless File.exist?(path)

      require path
      Base.subclasses.find { it.namespace == namespace }
    end
  end
end
