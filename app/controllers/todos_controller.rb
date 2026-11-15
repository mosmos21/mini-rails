# frozen_string_literal: true

class TodosController < MiniRails::Controller
  def index
    @todos = Todo.all
  end

  def show
    @todo = Todo.find(params[:id])
  end

  def create
    Todo.create(title: params[:title], done: false)
    redirect_to "/todos"
  end
end
