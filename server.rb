require_relative "lib/mini_rack"
require_relative "lib/kitty"

app = MiniRack::Builder.parse_config("config.ru").to_app
Kitty::Server.new("localhost", 3000, app).run
