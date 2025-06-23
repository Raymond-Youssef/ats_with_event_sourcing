class JobSerializer
  def self.collection(jobs)
    jobs.
      includes(:latest_event).
      with_applications_stats.
      map { |app| new(app).as_json }
  end

  def initialize(job)
    @job = job
  end

  def as_json
    {
      id: job.id,
      name: job.name,
      status: job.status,
    }
  end

  private

  attr_reader :job
end
