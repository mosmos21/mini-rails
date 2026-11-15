# frozen_string_literal: true

class String
  def underscore
    MiniRails::Inflector.underscore(self)
  end

  def camelize
    MiniRails::Inflector.camelize(self)
  end

  def pluralize
    MiniRails::Inflector.pluralize(self)
  end

  def singularize
    MiniRails::Inflector.singularize(self)
  end
end
