

class Job < ApplicationRecord
  include EventSourceable

  has_many :applications

  validates :name, presence: true

  def default_status
    'deactivated'
  end

  def self.statuses_map
    {
      deactivated: Job::Event::Deactivated,
      activated: Job::Event::Activated,
    }
  end
end