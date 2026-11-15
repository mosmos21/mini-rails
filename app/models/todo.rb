# frozen_string_literal: true

class Todo < MiniRails::Model
  has_many :tasks
end
