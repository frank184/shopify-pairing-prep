def summarize(events)
  event_ids = Set.new
  services = {}
  invalid_indices = []

  events.each.with_index do |event, index|
    e = Event.new(event)

    if !e.valid?
      # Record its index as invalid
      invalid_indices << index
      next
    elsif event_ids.include?(e.event_id)
      # Silently skip this valid duplicate
      next
    else
      # Aggregate it and remember its ID
      services[e.service] ||= { count: 0, total: 0, failed: 0 }
      services[e.service][:count] += 1
      services[e.service][:total] += e.duration_ms
      services[e.service][:failed] += 1 if e.status == "failed"
      services[e.service][:average] = services[e.service][:total].to_f / services[e.service][:count]
      event_ids.add(e.event_id)
    end
  end

  { services: services, invalid_indices: invalid_indices }
end

class Event
  attr_reader :event_id, :service, :status, :duration_ms

  def initialize(event)
    @event_id = event[:event_id]
    @service = event[:service]
    @status = event[:status]
    @duration_ms = event[:duration_ms]
  end

  def valid?
    duration_is_a_nonnegative_integer? &&
    event_id_is_a_non_whitespace_string? &&
    service_is_a_non_whitespace_string? &&
    status_is_valid?
  end

  private

  def duration_is_a_nonnegative_integer?
    @duration_ms.is_a?(Integer) && @duration_ms >= 0
  end

  def event_id_is_a_non_whitespace_string?
    @event_id.is_a?(String) && !@event_id.strip.empty?
  end

  def service_is_a_non_whitespace_string?
    @service.is_a?(String) && !@service.strip.empty?
  end

  def status_is_valid?
    %w[ok failed].include?(@status)
  end
end

# class Summarizer

#   def initialize
#     @event_ids = Set.new
#   end

#   def summarize(events)
#     services = {}
#     invalid_indices = []

#     events.each.with_index do |event, index|
#       e = Event.new(event)

#       if !e.valid?
#         invalid_indices << index
#         next
#       elsif @event_ids.include?(e.event_id)
#         next
#       else
#         services[e.service] ||= { count: 0, total: 0, failed: 0 }
#         services[e.service][:count] += 1
#         services[e.service][:total] += e.duration_ms
#         services[e.service][:failed] += 1 if e.status == "failed"
#         services[e.service][:average] = services[e.service][:total].to_f / services[e.service][:count]
#         @event_ids.add(e.event_id)
#       end
#     end

#     { services: services, invalid_indices: invalid_indices }
#   end
# end
