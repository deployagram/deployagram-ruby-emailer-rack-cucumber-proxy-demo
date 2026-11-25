require "minitest"
require "net/http"
require "uri"

# The steps' world: the Emailer's address and path, and a helper that sends a request to it.
module EmailerWorld
  EMAILER_EMAIL_PATH = "/Emailer/email".freeze
  EMAILER_URL = "http://localhost:8080".freeze

  # Sends a request to the Emailer, and returns the response.
  def send_request(method, body: nil, content_type: "application/json", path: EMAILER_EMAIL_PATH)
    uri = URI(EMAILER_URL + path)
    request = Net::HTTP.const_get(method.to_s.capitalize).new(uri)
    request["Accept"] = "application/json"
    if body
      request["Content-Type"] = content_type
      request.body = body
    end
    Net::HTTP.start(uri.host, uri.port) { |http| http.request(request) }
  end
end

World(EmailerWorld, Minitest::Assertions)
