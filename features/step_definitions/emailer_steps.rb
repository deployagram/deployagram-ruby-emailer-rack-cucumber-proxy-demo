EMAIL_JSON = <<~JSON.freeze
  {
    "email": "eddie@eddie.com",
    "subject": "Test email subject in here",
    "body": "Simple text email body"
  }
JSON

When("DontForget posts a valid email to the Emailer") do
  @response = send_request(:post, body: EMAIL_JSON)
end

When("DontForget posts a body that is not JSON to the Emailer") do
  @response = send_request(:post, body: "this is not json")
end

When("DontForget sends a GET request to the Emailer") do
  @response = send_request(:get)
end

Then("the response is 204 No Content") do
  assert_equal "204", @response.code
end

Then("the response is 400 Bad Request") do
  assert_equal "400", @response.code
end

Then("the response is 405 Method Not Allowed") do
  assert_equal "405", @response.code
end

Then("the response is JSON") do
  assert_includes @response["content-type"], "application/json"
end
