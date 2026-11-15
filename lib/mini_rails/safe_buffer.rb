# frozen_string_literal: true

module MiniRails
  class SafeBuffer < String
    def to_s
      self
    end
  end
end
