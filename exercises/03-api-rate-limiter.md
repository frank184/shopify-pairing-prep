# Exercise 3: API rate limiter

Original platform coding practice, not a reported Shopify question. This replaces the previous debugging exercise. Allow 30 minutes for implementation and tests, followed by a short review. No network server, threads, Redis or real-time waits.

## Task

Build an in-memory sliding-window rate limiter that independently limits each API client. It retains state across calls on the same instance. Different instances are independent.

```ruby
limiter = RateLimiter.new(limit: 2, window: 10)
limiter.allow?('client-a', now: 0)  # true
limiter.allow?('client-a', now: 1)  # true
limiter.allow?('client-a', now: 2)  # false
limiter.allow?('client-a', now: 10) # true
```

## Contract

- `limit` and `window` must be positive integers. Reject invalid constructor arguments with `ArgumentError`.
- `allow?(client_id, now:)` returns `true` when the request is accepted and `false` when rejected.
- Count previously accepted requests for that client whose timestamps fall in **(now - window, now]**. The lower boundary is excluded; the upper boundary is included.
- If fewer than `limit` requests remain in that window, accept and record the new request. Otherwise reject it.
- Rejected requests do not consume capacity or extend a penalty period.
- Requests at the same timestamp are distinct requests, and each accepted request counts.
- Client IDs are case-sensitive nonempty strings. Assume client IDs and timestamps are valid; don't spend this exercise building additional input validation.
- Time is supplied as integer seconds and never moves backward across calls on an instance. Equal timestamps are allowed. No real clock or sleeping is needed.
- Clients have independent limits. Calls are sequential on one instance; concurrency and shared enforcement across processes are outside the implementation scope.

In the example, the request at time 0 has expired by time 10, while the request at time 1 still counts. A different client has its own capacity.

## Start here

Open `starter-ruby/exercise_3/rate_limiter.rb` and `rate_limiter_test.rb`. From the prep folder run:

```sh
ruby starter-ruby/exercise_3/rate_limiter_test.rb -v
```

The starter test is deliberately skipped. Remove the skip when you begin, see the test fail, then implement a first working case. Choose your own additional tests from the contract. Use your normal documentation and AI tools, and review the code you accept.

Before coding, explain the state you need and when an old accepted request stops counting. You drive the design; your partner answers requirement questions.

## Finish

At 30 minutes, run your tests and explain what works, what remains, and the time/space cost of your actual implementation. Briefly discuss how you'd handle a busy client and reclaim state for inactive clients. These are discussion prompts, not mandatory extensions. Don't implement distributed rate limiting or add a server.

The previous [window debugging task](bonus/window-debugging/README.md) and its code remain available as optional practice; they are no longer the active exercise 3.
