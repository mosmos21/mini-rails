# frozen_string_literal: true

module MiniRails
  module Reflection
    class HasManyReflection
      attr_reader :name, :model

      def initialize(name, model)
        @name = name
        @model = model
      end

      def klass
        @klass ||= Object.const_get(name.to_s.singularize.camelize)
      end

      def foreign_key
        @foreign_key ||= :"#{model.name.underscore}_id"
      end
    end
  end
end
