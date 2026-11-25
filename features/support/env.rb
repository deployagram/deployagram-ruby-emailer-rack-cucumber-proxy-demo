require "dotenv"
require_relative "../../lib/emailer/server"

Dotenv.load(File.expand_path("../../.env", __dir__))

# The Emailer runs in this process, as the application under test. It starts once, before the first scenario.
BeforeAll do
  $emailer = Emailer::Server.new.start
end

AfterAll do
  $emailer&.stop
end
