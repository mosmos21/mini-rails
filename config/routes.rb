# frozen_string_literal: true

MiniRails.application.routes.draw do
  get "/todos", to: "todos#index"
  get "/todos/:id", to: "todos#show"
  post "/todos", to: "todos#create"
  patch "/todos/:id", to: "todos#update"

  post "/todos/:todo_id/tasks", to: "tasks#create"
end
