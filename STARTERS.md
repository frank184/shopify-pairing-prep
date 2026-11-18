# Run your first setup check

Choose just one language section. Use your familiar project/test harness if it already works. These starters contain a tiny environment check and an unfinished function; there is no exercise solution or dependency installation.

## Open a terminal in the pack

From your usual WSL terminal:

```sh
cd ~/dev/interviews/shopify-pairing-prep
code .
```

Use VS Code's WSL terminal. Run the commands below from this folder.

## JavaScript: two files, one command

- Edit [solution.cjs](starter-js/solution.cjs) to implement `summarize` during the exercise. It currently throws deliberately.
- Edit [solution.test.cjs](starter-js/solution.test.cjs) to add tests. It contains a smoke test and an explicitly skipped placeholder.

Check Node and run the test file:

```sh
node --version
node starter-js/solution.test.cjs
```

Expected: one passing smoke test and one skipped placeholder. The skipped test means **exercise behavior hasn't been tested yet**. There is no `npm install` step.

Now prove failures are visible:

1. In `solution.test.cjs`, change the expected `[2, 4]` at the end of the assertion to `[2, 5]`.
2. Save and run the same command. Expect an assertion failure showing actual versus expected values.
3. Restore `[2, 4]`, save, and run again. Expect the smoke test to pass.

You're ready to open [exercise 1](exercises/01-event-summary.md). Agree on the output shape, replace the skipped placeholder with a real assertion, remove `.skip`, and implement a small case in `solution.cjs`. A failing exercise test before implementation is expected.

The setup was verified here on Node v25.8.2. You don't need to upgrade just to match that version. If your installed version cannot run it, share the error before changing your environment.

## Ruby: execution check, then your test harness

- Edit [solution.rb](starter-ruby/solution.rb) to implement `summarize` during the exercise. It currently raises `NotImplementedError` deliberately.
- [smoke.rb](starter-ruby/smoke.rb) is a plain Ruby assertion check; it doesn't call the unfinished function.

```sh
ruby --version
ruby starter-ruby/smoke.rb
```

Expected: `Environment smoke check passed. Exercise implementation is still missing.`

Prove failures are visible: in `smoke.rb`, change the expected `[2, 4]` to `[2, 5]`, save and run again. Expect `Assertion failed`. Restore `[2, 4]` and confirm it passes.

For the exercise, use your existing RSpec/Minitest setup if available. If you want to stay dependency-free, create `starter-ruby/solution_test.rb` with:

```ruby
require_relative 'solution'

# Replace this expected value if you agree on a different output contract.
expected = { services: {}, invalid_indices: [] }
actual = summarize([])
raise "Expected #{expected.inspect}, got #{actual.inspect}" unless actual == expected
puts 'Empty-input test passed'
```

Run `ruby starter-ruby/solution_test.rb`. Initially it should fail because `summarize` isn't implemented. Implement that smallest case, then add the prompt's examples. The sample expected shape is a choice for practice, not a required Shopify interface.

Verified November 17 in your interactive WSL shell: Ruby 3.4.5 runs and `ruby starter-ruby/smoke.rb` passes. Ruby is loaded by your interactive shell setup; the earlier non-interactive check did not find it.

## TypeScript: use the setup you already trust

There is no TypeScript starter in this pack. Open a familiar working TS project or a disposable copy of its minimal test configuration, create a small function and test, and run its usual test command. Verify a deliberate failing assertion as above. Avoid modifying a production repository for practice.

If you don't have a working TS harness, tell me your usual runner and environment so we can build the minimal setup together. Don't spend the practice window choosing new build tools.

## What comes next

Return to [Start Here, step 3](START-HERE.md#3-start-the-first-exercise-with-me). Setup has confirmed your execution loop; now you'll use it to solve the first prompt. Keep the timer off until you're oriented.
