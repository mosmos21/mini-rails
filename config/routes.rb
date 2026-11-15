# frozen_string_literal: true

MiniRails.application.routes.draw do
  get "/todos", to: "todos#index"
  get "/todos/:id", to: "todos#show"
  post "/todos", to: "todos#create"

  post "/todos/:todo_id/tasks", to: "tasks#create"
end
