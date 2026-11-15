# frozen_string_literal: true

require "socket"

module Kitty
  class Server
    def initialize(host, port, app)
      @server = TCPServer.open(host, port)
      @app = app
    end

    def run
      loop do
        sock = @server.accept

        begin
          response = begin
            http_request = HttpRequest.parse(sock)
            @app.call(RequestEnv.build(http_request))
          rescue HttpRequest::ParseError => e
            next if e.cause.is_a?(EOFError)

            [400, {}, []]
          rescue => e
            warn e.full_message
            [500, {}, []]
          end

          write_response(sock, response)
        rescue Errno::EPIPE, Errno::ECONNRESET
        ensure
          sock.close
        end
      end
    end

    private

    def write_response(sock, response)
      response_status, headers, body = response

      sock.write("HTTP/1.1 #{response_status} \r\n")
      header_str = headers.merge({ "connection" => "close" }).map { |k, v| "#{k}: #{v}\r\n" }.join
      sock.write(header_str)
      sock.write("\r\n")

      begin
        body.each { sock.write(it) }
      rescue => e
        warn e.full_message
      end
    ensure
      body.close if body.respond_to?(:close)
    end
  end
end
