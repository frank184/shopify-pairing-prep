// Intentionally faulty exercise code. See README.md for the contract.
function recentIds(events, now, window) {
  const result = [];
  for (const event of events) {
    if (event.timestamp < now - window) break;
    if (event.timestamp >= now - window) result.push(event.id);
  }
  return result;
}
module.exports = { recentIds };
