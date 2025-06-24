

class Job < ApplicationRecord
  include EventSourceable

  has_many :applications

  validates :name, presence: true

  scope :with_applications_stats, -> {
    select("jobs.*", "
      COUNT(*) FILTER (WHERE events.type = '#{Application::Event::Hired.name}') as hired_candidates_count,
      COUNT(*) FILTER (WHERE events.type = '#{Application::Event::Rejected.name}') as rejected_candidates_count,
      COUNT(*) FILTER (
        WHERE events.type NOT IN ('#{Application::Event::Hired.name}', '#{Application::Event::Rejected.name}')
          OR (applications.id IS NOT NULL AND events.id IS NULL)
      ) as ongoing_applications_count").
      left_joins(applications: :latest_event).
      group("jobs.id")
  }

  def default_status = "deactivated"

  def self.statuses_map
    {
      deactivated: Job::Event::Deactivated,
      activated: Job::Event::Activated
    }
  end
end
