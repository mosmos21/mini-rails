# frozen_string_literal: true

MiniRails::Schema.define do
  create_table :todos do |t|
    t.string :title
    t.boolean :done
  end

  create_table :tasks do |t|
    t.integer :todo_id
    t.string :title
  end
end
