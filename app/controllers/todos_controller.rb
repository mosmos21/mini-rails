# frozen_string_literal: true

class TodosController < MiniRails::Controller
  def index
    render plain: "todos#index"
  end

  def show
    render plain: "todos#show"
  end

  def create
    render plain: "todos#create"
  end
end
