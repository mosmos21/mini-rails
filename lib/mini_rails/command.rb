# frozen_string_literal: true

require_relative "inflector"
require_relative "core_ext/string/inflections"
require_relative "command/base"
require_relative "tasks"

module MiniRails
  module Command
    def self.invoke(namespace, args)
      if (command = find_by_namespace(namespace))
        command.perform(args)
      elsif task_defined?(namespace)
        Tasks.invoke(namespace)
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

    def self.task_defined?(namespace)
      Dir.glob(File.join(__dir__, "tasks", "*.rb")).each { Tasks.load_tasks(it) }

      Tasks.task_defined?(namespace)
    end
  end
end
