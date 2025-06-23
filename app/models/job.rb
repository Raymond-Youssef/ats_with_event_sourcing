

class Job < ApplicationRecord
  include EventSourceable

  has_many :applications

  validates :name, presence: true

  scope :with_applications_stats, -> {
    select("jobs.*", "
      COUNT(*) FILTER (WHERE events.type = '#{Application::Event::Hired.name}') as hired_count,
      COUNT(*) FILTER (WHERE events.type = '#{Application::Event::Rejected.name}') as rejected_count,
      COUNT(*) FILTER (
        WHERE events.type NOT IN ('#{Application::Event::Hired.name}', '#{Application::Event::Rejected.name}')
          OR events.type IS NULL
      ) as ongoing_count").
      left_joins(applications: :events).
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
