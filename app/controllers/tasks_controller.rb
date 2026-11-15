# frozen_string_literal: true

class TasksController < MiniRails::Controller
  def create
    todo = Todo.find(params[:todo_id])
    todo.tasks.create(title: params[:title])

    redirect_to "/todos/#{todo.id}"
  end
end
