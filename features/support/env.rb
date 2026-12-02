require "dotenv"
require "deployagram/cucumber"
require_relative "../../lib/emailer/server"

Dotenv.load(File.expand_path("../../.env", __dir__))

# No Proxy: the Emailer is called directly, and the feature records its own call with Deployagram::Inbound, as the
# BookOverflow demos do, since no Proxy sees it. The Emailer does not call out, so nothing else needs a Proxy.
Deployagram::Cucumber.install(proxy: false)

# The Emailer runs in this process, as the application under test. It starts once, before the first scenario.
BeforeAll do
  $emailer = Emailer::Server.new.start
end

AfterAll do
  $emailer&.stop
  Deployagram::Cucumber.stop
end

# Deployagram: finds or starts the Collector, and ends each scenario's sequence diagram after it.
Before do |test_case|
  Deployagram::Cucumber.before_scenario(test_case)
end

After do |test_case|
  Deployagram::Cucumber.after_scenario(test_case)
end
