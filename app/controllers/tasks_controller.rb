# frozen_string_literal: true

class TasksController < MiniRails::Controller
  before_action :set_todo
  before_action :reject_done_todo, only: :create

  def create
    @todo.tasks.create(title: params[:title])

    redirect_to "/todos/#{@todo.id}"
  end

  private

  def set_todo
    @todo = Todo.find(params[:todo_id])
  end

  def reject_done_todo
    redirect_to "/todos/#{@todo.id}" if @todo.done?
  end
end
