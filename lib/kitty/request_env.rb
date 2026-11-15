# frozen_string_literal: true

module Kitty
  class RequestEnv
    def self.build(http_request)
      request_env = {}

      request_env["REQUEST_METHOD"] = http_request.method_token
      request_env["SCRIPT_NAME"] = ""

      path_info, query_string = http_request.path.split("?", 2)
      request_env["PATH_INFO"] = path_info
      request_env["QUERY_STRING"] = query_string || ""

      server = http_request.fields["host"].split(":")
      request_env["SERVER_NAME"] = server[0]
      request_env["SERVER_PROTOCOL"] = http_request.status
      request_env["SERVER_PORT"] = server[1] || "80"

      request_env["rack.url_scheme"] = "http"
      request_env["rack.errors"] = $stderr

      http_request.fields.slice("content-type", "content-length").each do |key, value|
        request_env[key.upcase.gsub("-", "_")] = value
      end

      http_request.fields.except("content-type", "content-length").each do |key, value|
        request_env["HTTP_#{key.upcase.gsub("-", "_")}"] = value
      end
      request_env["rack.input"] = http_request.body if http_request.body

      request_env
    end
  end
end
