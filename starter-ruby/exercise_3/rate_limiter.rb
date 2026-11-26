class RateLimiter
  def initialize(limit:, window:)
    raise ArgumentError, 'Limit must be a positive integer' unless limit.is_a?(Integer) && limit.positive?
    raise ArgumentError, 'Window must be a positive integer' unless window.is_a?(Integer) && window.positive?
  
    @limit = limit
    @window = window
    @requests = Hash.new { |h, k| h[k] = [] }
  end

  def allow?(client_id, now:)
    raise ArgumentError, 'Client ID must be non-empty string' unless client_id.is_a?(String) && !client_id.strip.empty?
    raise ArgumentError, 'Now must be an integer' unless now.is_a?(Integer)

    cutoff = now - @window
    timestamps = @requests[client_id]
    timestamps.reject! { |t| t <= cutoff }

    if timestamps.size < @limit
      timestamps << now
      true
    else
      false
    end
  end
end
