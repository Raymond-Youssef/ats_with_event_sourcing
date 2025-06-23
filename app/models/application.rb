
class Application < ApplicationRecord
  include EventSourceable

  EXCLUDED_EVENTS_FROM_STATUS = %w[Application::Event::Note].freeze

  belongs_to :job
  has_one :latest_event, -> { where.not(type: EXCLUDED_EVENTS_FROM_STATUS) },
          class_name: '::Event', as: :eventable

  validates :candidate_name, presence: true

  scope :from_activated_jobs, -> {
    includes(:job).merge(Job.filter_by_status(:activated))
  }

  scope :with_notes_count, -> {
    select("applications.*", "(
      SELECT COUNT(*)
      FROM events
      WHERE events.eventable_id = applications.id
        AND events.eventable_type = '#{self.name}'
        AND events.type = '#{Application::Event::Note.name}'
      ) as notes_count")
  }

  scope :with_last_interview_date, -> {
    select("applications.*", "(
      SELECT events.metadata->>'interview_date'
      FROM events
      WHERE events.eventable_id = applications.id
        AND events.eventable_type = '#{self.name}'
        AND events.type = '#{Application::Event::Interview.name}'
      ORDER BY events.created_at DESC
      LIMIT 1
    ) as last_interview_date")
  }


  def default_status = "applied"

  def self.statuses_map
    {
      hired: Application::Event::Hired,
      interview: Application::Event::Interview,
      note: Application::Event::Note,
      rejected: Application::Event::Rejected
    }
  end
end