# frozen_string_literal: true

module MiniRails
  class Controller
    class ActionNotFound < StandardError; end

    attr_reader :env, :action_name

    def dispatch(action, env)
      raise ActionNotFound unless respond_to?(action)

      @response = Response.new
      @env = env
      @action_name = action

      public_send(action)

      @response.to_a
    end

    private

    def render(plain:)
      @response.status = 200
      @response.headers["content-type"] = "text/plain; charset=utf-8"
      @response.body = plain
    end
  end
end
