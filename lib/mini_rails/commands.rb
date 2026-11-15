# frozen_string_literal: true

require_relative "command"

aliases = {
  "c" => "console",
  "s" => "server"
}

command = ARGV.shift
command = aliases[command] || command

MiniRails::Command.invoke(command, ARGV)
