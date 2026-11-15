# frozen_string_literal: true

module MiniRails
  module Inflector
    module_function

    def underscore(camel_cased_word)
      camel_cased_word.gsub(/(?<!\A)[A-Z]/) { "_#{it}" }.downcase
    end

    def camelize(term)
      term.split("_").map(&:capitalize).join
    end

    def pluralize(word)
      "#{word}s"
    end

    def singularize(word)
      word.delete_suffix("s")
    end
  end
end
