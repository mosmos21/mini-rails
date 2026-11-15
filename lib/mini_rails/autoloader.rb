# frozen_string_literal: true

module MiniRails
  class Autoloader
    def initialize
      @dirs = []
    end

    def push_dir(dir)
      @dirs << dir
    end

    def setup
      @dirs.each do |dir|
        Dir.glob("*.rb", base: dir).each do |basename|
          cname = basename.delete_suffix(".rb").camelize
          Object.autoload(cname.to_sym, File.join(dir, basename))
        end
      end
    end
  end
end
