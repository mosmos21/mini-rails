# frozen_string_literal: true

module MiniRails
  module Tasks
    @tasks = {}
    @scope = []

    def self.load_tasks(path)
      instance_eval(File.read(path), path)
    end

    def self.namespace(name)
      @scope.push(name)
      yield
    ensure
      @scope.pop
    end

    def self.task(name, &block)
      @tasks[[*@scope, name].join(":")] = block
    end

    def self.task_defined?(name)
      @tasks.key?(name)
    end

    def self.invoke(name)
      @tasks.fetch(name).call
    end
  end
end
