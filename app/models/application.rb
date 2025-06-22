
class Application < ApplicationRecord
  include EventSourceable

  EXCLUDED_EVENTS_FROM_STATUS = %w[Application::Event::Note].freeze

  belongs_to :job

  validates :candidate_name, presence: true

  def latest_event = events.where.not(type: EXCLUDED_EVENTS_FROM_STATUS).first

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