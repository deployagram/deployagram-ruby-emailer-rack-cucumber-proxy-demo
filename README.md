# Emailer demo (Rack, Cucumber)

The Emailer as a Rack application served by Puma, with Cucumber service tests written in Gherkin. The features call
the Emailer over HTTP, and record each call to the Deployagram Collector with `Deployagram::Inbound`, since no Proxy
sees a call the test makes itself. The Emailer makes no outbound calls, so it needs no Proxy.

## The features

- `features/receive_email.feature`: a valid email is accepted, with `204 No Content` and a JSON content type.
- `features/reject_invalid_email_request.feature`: a body that is not JSON gets `400`, and a GET gets `405`.

## Run the tests

Docker must be running. `.env` holds the Deployagram licence key and cloud credentials, and `.deployagram` holds the
licence file. Both are kept out of git.

```bash
bundle install
bundle exec cucumber
```

Each scenario is one sequence diagram, named `<feature file>.<scenario name>`.

## License Files

You will need to obtain a license to be able to use Deployagram. This can be done through the deployagram.com site.
