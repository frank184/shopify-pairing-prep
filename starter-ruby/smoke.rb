require_relative 'solution'
raise 'Assertion failed' unless [1, 2].map { |n| n * 2 } == [2, 4]
puts 'Environment smoke check passed. Exercise implementation is still missing.'
# Change [2, 4] above to [2, 5] once to verify failures are visible, then restore.
