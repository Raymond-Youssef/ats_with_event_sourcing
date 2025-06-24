class JobSerializer
  SELECTED_ATTRIBUTES = %i[id name status hired_candidates_count rejected_candidates_count ongoing_applications_count].freeze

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
    job.slice(*SELECTED_ATTRIBUTES)
  end

  private

  attr_reader :job
end
