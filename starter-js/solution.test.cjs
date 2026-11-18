const test = require('node:test');
const assert = require('node:assert/strict');
const { summarize } = require('./solution.cjs');

test('environment smoke test: assertions and imports work', () => {
  assert.equal(typeof summarize, 'function');
  assert.deepEqual([1, 2].map(n => n * 2), [2, 4]);
});

test.skip('replace with your chosen summary contract and examples', () => {
  // Decide the output shape, write the assertion, then remove .skip.
  summarize([]);
});
