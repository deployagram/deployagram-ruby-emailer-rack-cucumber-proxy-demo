Feature: Receive an email
  The Emailer accepts a valid email, logs it, and sends nothing.

  Scenario: Accepts an email request
    When EmailClient posts a valid email to the Emailer
    Then the response is 204 No Content
    And the response is JSON
