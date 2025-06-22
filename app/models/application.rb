
class Application < ApplicationRecord
  include EventSourceable

  belongs_to :job

  validates :candidate_name, presence: true


  def default_status = 'applied'

  def self.statuses_map
    {
      hired: Application::Event::Hired,
      interview: Application::Event::Interview,
      note: Application::Event::Note,
      rejected: Application::Event::Rejected,
    }
  end
end