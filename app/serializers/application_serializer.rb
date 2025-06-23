class ApplicationSerializer
  PRELOADED_ASSOCIATIONS = %i[job latest_event].freeze

  def self.collection(applications)
    applications.
      includes(PRELOADED_ASSOCIATIONS).
      with_notes_count.
      with_last_interview_date.
      map { |app| new(app).as_json }
  end

  def initialize(application)
    @application = application
  end

  def as_json
    {
      id: application.id,
      job_name: application.job.name,
      candidate_name: application.candidate_name,
      status: application.status,
      notes_count: application.notes_count,
      last_interview_date: application.last_interview_date
    }
  end

  private

  attr_reader :application
end
