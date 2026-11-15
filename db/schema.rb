# frozen_string_literal: true

MiniRails::Schema.define do
  create_table :todos do |t|
    t.string :title
    t.boolean :done
  end
end
