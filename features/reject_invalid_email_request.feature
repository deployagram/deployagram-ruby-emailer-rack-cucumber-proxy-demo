Feature: Reject an invalid email request
  The Emailer refuses a request it cannot read as an email, and a request that is not a POST.

  Scenario: Rejects a body that is not JSON
    When EmailClient posts a body that is not JSON to the Emailer
    Then the response is 400 Bad Request

  Scenario: Rejects a request that is not a POST
    When EmailClient sends a GET request to the Emailer
    Then the response is 405 Method Not Allowed
