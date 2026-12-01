# JobScheduler class to manage job selection based on global and tenant limits
class JobScheduler
  attr_reader :pending, :running
  def initialize(pending = [], running = [], now: 100, global_limit: 3, tenant_limit: 1)
    # sort pending jobs by ready_at time and job ID for selection order
    @pending = pending.sort_by { |job| [job[:ready_at], job[:id]] }
    # group pending jobs by tenant for round-robin selection
    @tenant_pending = @pending.group_by { |job| job[:tenant] }

    @now = now                          # current time for job eligibility
    raise ArgumentError, "now must be an integer" if @now.nil? || !@now.is_a?(Integer)
    @global_limit = global_limit        # maximum number of jobs globally
    raise ArgumentError, "global_limit must be a non-negative integer" if @global_limit.nil? || !@global_limit.is_a?(Integer) || @global_limit < 0
    @tenant_limit = tenant_limit        # maximum number of jobs per tenant
    raise ArgumentError, "tenant_limit must be a non-negative integer" if @tenant_limit.nil? || !@tenant_limit.is_a?(Integer) || @tenant_limit < 0

    @tenant_running = Hash.new(0)       # count of running jobs per tenant
    @running = running                  # store the list of running jobs
    running.each do |job|
      tenant = job[:tenant]             # get the tenant of the running job
      @tenant_running[tenant] += 1      # increment the tenant's count of running jobs
    end
  end

  def select_jobs
    @selected = []                      # list of selected jobs
    @selected_counts = Hash.new(0)      # count of selected jobs per tenant
    tenant_indices = Hash.new(0)        # current index for each tenant's pending jobs
    output = []                         # list of selected job IDs to return

    selected_this_round = true          # initialize to enter loop at least once
    while selected_this_round           # continue while rounds are successful
      selected_this_round = false       # reset the flag for this round

      tenants_to_drop = []              # list of tenants to remove from pending list after this round
      @tenant_pending.each do |tenant, jobs|
        next if tenant_job_count(tenant) >= @tenant_limit
        break if global_job_count >= @global_limit

        index = tenant_indices[tenant]  # get the current index for tenant's pending jobs
        job = jobs[index]               # get the next job for this tenant
        if job.nil?                     # no more jobs for this tenant
          tenants_to_drop << tenant     # mark tenant for removal from pending list
          next                          # skip to the next tenant
        end

        tenant_indices[tenant] += 1     # move to the next job for this tenant

        if eligible?(tenant, job[:ready_at])
          selected_this_round = true    # mark that we selected a job this round
          @selected_counts[tenant] += 1 # increment the count of selected jobs for this tenant
          output << job[:id]            # add the job ID to the output list
          @selected << job              # add the job to the list of selected jobs
        else
          tenants_to_drop << tenant     # mark tenant for removal from pending list
          next                          # skip to the next tenant if job is not eligible
        end
      end

      # Remove tenants that have no more pending jobs
      tenants_to_drop.each { |tenant| @tenant_pending.delete(tenant) }
    end

    output
  end

  private

  def eligible?(tenant, ready_at)
    return false if ready_at > @now
    return false if global_job_count >= @global_limit
    return false if tenant_job_count(tenant) >= @tenant_limit
    true
  end

  def tenant_job_count(tenant)
    @tenant_running[tenant] + @selected_counts[tenant]
  end

  def global_job_count
    @running.size + @selected.size
  end
end

def schedule_jobs(pending, running, now: 100, global_limit: 3, tenant_limit: 1)
  scheduler = JobScheduler.new(pending, running, now: now, global_limit: global_limit, tenant_limit: tenant_limit)
  scheduler.select_jobs
end
