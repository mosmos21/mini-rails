# frozen_string_literal: true

require "uri"

module MiniRails
  class Controller
    class ActionNotFound < StandardError; end
    class BadRequest < StandardError; end

    def self._process_action_callbacks
      @process_action_callbacks ||= []
    end

    def self.before_action(name, only: nil)
      _process_action_callbacks << [name, Array(only).map(&:to_s)]
    end

    attr_reader :env, :params, :action_name

    def dispatch(action, env)
      raise ActionNotFound unless respond_to?(action)

      @response = Response.new
      @env = env
      @action_name = action
      @params = build_params(env)

      run_callbacks
      public_send(action) unless performed?
      render unless performed?

      @response.to_a
    end

    private

    def build_params(env)
      params = {}

      params.merge!(decode_form(env["rack.input"].read)) if form_request?(env)
      params.merge!(decode_form(env["QUERY_STRING"]))
      params.merge!(env["mini_rails.request.path_parameters"])

      params
    end

    def form_request?(env)
      env["CONTENT_TYPE"]&.start_with?("application/x-www-form-urlencoded") && env["rack.input"]
    end

    def decode_form(string)
      URI.decode_www_form(string).to_h.transform_keys(&:to_sym)
    rescue ArgumentError => e
      raise BadRequest, "Invalid request parameters: #{e.message}"
    end

    def render(plain: nil)
      @response.status = 200
      if plain
        @response.headers["content-type"] = "text/plain; charset=utf-8"
        @response.body = plain
      else
        @response.headers["content-type"] = "text/html; charset=utf-8"
        content = render_template(template_path)
        @response.body = layout_path ? render_template(layout_path) { content } : content
      end
    end

    def render_template(path)
      SafeBuffer.new(Template.new(File.read(path)).result(binding))
    end

    def layout_path
      [controller_path, "application"]
        .map { File.join(views_path, "layouts", "#{it}.html.erb") }
        .find { File.exist?(it) }
    end

    def views_path
      File.join(MiniRails.application.class.root, "app", "views")
    end

    def template_path
      File.join(views_path, controller_path, "#{action_name}.html.erb")
    end

    def controller_path
      self.class.name.delete_suffix("Controller").underscore
    end

    def redirect_to(location, status: 302)
      @response.status = status
      @response.headers["location"] = location
      @response.body = ""
    end

    def run_callbacks
      self.class._process_action_callbacks.each do |name, only|
        next unless only.empty? || only.include?(action_name)

        send(name)
        return if performed?
      end
    end

    def performed?
      !@response.body.nil?
    end
  end
end
