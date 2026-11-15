# frozen_string_literal: true

module MiniRails
  class Response
    attr_accessor :status, :headers
    attr_reader :body

    def initialize(status: nil, headers: {}, body: nil)
      @status = status
      @headers = headers
      self.body = body
    end

    def body=(body)
      @body = body.is_a?(String) ? [body] : body
    end

    def to_a
      [status, headers, body]
    end
  end
end
