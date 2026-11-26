require 'set'

def deployment_order(services)
  plan = []
  unplanned = services.keys - plan

  while unplanned.any?
    next_service = unplanned.filter { |name| eligible?(name, plan, services) }.sort.first
    raise ArgumentError, "Circular dependency detected" if next_service.nil?
    plan << next_service
    unplanned = services.keys - plan
  end

  plan
end

def eligible?(name, plan, services)
  services[name].all? do |dep|
    raise ArgumentError, "Missing dependency: #{dep}" unless services.key?(dep)
    plan.include?(dep)
  end
end
