# frozen_string_literal: true

require "cgi"
require "erb"

module MiniRails
  class Template < ERB
    def self.escape(value)
      value.is_a?(SafeBuffer) ? value : CGI.escapeHTML(value.to_s)
    end

    def set_eoutvar(compiler, eoutvar = "_erbout")
      super
      compiler.insert_cmd = "#{eoutvar}.<<MiniRails::Template.escape"
    end
  end
end
