

class Job < ApplicationRecord
  include EventSourceable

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