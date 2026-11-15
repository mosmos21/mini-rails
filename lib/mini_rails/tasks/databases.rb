# frozen_string_literal: true

namespace :db do
  namespace :schema do
    task :load do
      require APP_PATH

      load File.join(MiniRails.application.class.root, "db", "schema.rb")
    end
  end

  task :seed do
    require APP_PATH

    load File.join(MiniRails.application.class.root, "db", "seeds.rb")
  end
end
