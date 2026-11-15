# frozen_string_literal: true

class TodosController < MiniRails::Controller
  def index
    @todos = ["牛乳を買う", "Rack の SPEC を読み直す", "Router の記事を書く", "<b>太字</b>"]
  end

  def show
    @id = params[:id]
  end

  def create
    redirect_to "/todos"
  end
end
