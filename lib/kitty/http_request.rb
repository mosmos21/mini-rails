# frozen_string_literal: true

require "stringio"

module Kitty
  class HttpRequest
    class ParseError < StandardError; end

    attr_reader :method_token, :path, :status, :fields, :body

    def initialize(method_token:, path:, status:, fields:, body:)
      @method_token = method_token
      @path = path
      @status = status
      @fields = fields
      @body = body
    end

    def self.parse(sock)
      method_token, path, status = sock.readline().split(" ").map(&:strip)

      fields = {}
      while true do
        line = sock.readline()
        break if line == "\r\n"

        name, value = line.split(":", 2).map(&:strip)
        fields[name.downcase] = value
      end

      raise ParseError, "Host header is missing" if fields["host"].nil?

      body = if fields["content-length"].nil?
               nil
             else
               content_length = fields["content-length"].to_i
               StringIO.new(sock.read(content_length))
             end

      new(method_token:, path:, status:, fields:, body:)
    rescue => e
      raise ParseError, e.message
    end
  end
end
