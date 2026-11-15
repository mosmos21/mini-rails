# frozen_string_literal: true

class TodosController < MiniRails::Controller
  before_action :set_todo, only: [:show, :update]

  def index
    @todos = Todo.all
  end

  def show
  end

  def create
    Todo.create(title: params[:title], done: false)
    redirect_to "/todos"
  end

  def update
    @todo.done = params[:done]
    @todo.save

    redirect_to "/todos/#{@todo.id}"
  end

  private

  def set_todo
    @todo = Todo.find(params[:id])
  end
end
