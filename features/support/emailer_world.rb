require "minitest"
require "uri"
require "deployagram/inbound"

# The steps' world: the Emailer's address and path, and a helper that sends a request to it and records the call.
module EmailerWorld
  EMAILER_EMAIL_PATH = "/Emailer/email".freeze
  EMAILER_URL = "http://localhost:8080".freeze

  # Sends a request from DontForget to the Emailer, records it, and returns the response.
  def send_request(method, body: nil, content_type: "application/json", path: EMAILER_EMAIL_PATH)
    headers = { "Accept" => "application/json" }
    headers["Content-Type"] = content_type if body
    Deployagram::Inbound.call(Deployagram::Cucumber.environment.logger_client, caller: "ORG_ctm_01m33xaqvq0975h46w6bb18098:DontForget", callee: "Emailer",
                              uri: URI(EMAILER_URL + path), method: method, body: body, headers: headers)
  end
end

World(EmailerWorld, Minitest::Assertions)
