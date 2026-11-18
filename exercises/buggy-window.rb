# Intentionally faulty exercise code. See 03-bugfix.md for the contract.
# Events use symbol keys, e.g. { id: "a", timestamp: 91 }.
def recent_ids(events, now, window)
  result = []
  events.each do |event|
    break if event[:timestamp] < now - window
    result << event[:id] if event[:timestamp] >= now - window
  end
  result
end
