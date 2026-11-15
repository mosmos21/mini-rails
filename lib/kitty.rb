# frozen_string_literal: true

require "socket"
require "stringio"

module Kitty
  class Server
    def initialize(host, port, app)
      @server = TCPServer.open(host, port)
      @app = app
    end

    def run
      loop do
        sock = @server.accept

        request = parse(sock)
        response = @app.call(build_env(request))
        write_response(sock, response)

        sock.close
      end
    end

    private

    def parse(sock)
      method_token, path, status = sock.readline.split(" ").map(&:strip)

      fields = {}
      while true do
        line = sock.readline
        break if line == "\r\n"

        name, value = line.split(":", 2).map(&:strip)
        fields[name.downcase] = value
      end

      body = if fields["content-length"].nil?
               nil
             else
               StringIO.new(sock.read(fields["content-length"].to_i))
             end

      { method_token:, path:, status:, fields:, body: }
    end

    def build_env(request)
      env = {}

      env["REQUEST_METHOD"] = request[:method_token]
      env["SCRIPT_NAME"] = ""

      path_info, query_string = request[:path].split("?", 2)
      env["PATH_INFO"] = path_info
      env["QUERY_STRING"] = query_string || ""

      server = request[:fields]["host"].split(":")
      env["SERVER_NAME"] = server[0]
      env["SERVER_PROTOCOL"] = request[:status]
      env["SERVER_PORT"] = server[1] || "80"

      env["rack.url_scheme"] = "http"
      env["rack.errors"] = $stderr

      request[:fields].slice("content-type", "content-length").each do |key, value|
        env[key.upcase.gsub("-", "_")] = value
      end

      request[:fields].except("content-type", "content-length").each do |key, value|
        env["HTTP_#{key.upcase.gsub("-", "_")}"] = value
      end

      env["rack.input"] = request[:body] if request[:body]

      env
    end

    def write_response(sock, response)
      response_status, headers, body = response

      sock.write("HTTP/1.1 #{response_status} \r\n")
      header_str = headers.merge({ "connection" => "close" }).map { |k, v| "#{k}: #{v}\r\n" }.join
      sock.write(header_str)
      sock.write("\r\n")

      body.each { sock.write(it) }
    end
  end
end
