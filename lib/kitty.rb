# frozen_string_literal: true

require "socket"
require "stringio"

module Kitty
  class Server
    def initialize(host, port)
      @server = TCPServer.open(host, port)
    end

    def run
      loop do
        sock = @server.accept

        request = parse(sock)
        p request

        sock.write("HTTP/1.1 200 \r\n")
        sock.write("content-type: text/plain\r\n")
        sock.write("connection: close\r\n")
        sock.write("\r\n")
        sock.write("Hello, #{request[:path]}")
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
  end
end
