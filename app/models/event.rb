class Event < ApplicationRecord
  default_scope { order(created_at: :desc) }

  belongs_to :eventable, polymorphic: true

  validates :status, presence: true
  validates :eventable, presence: true

  def status
    self.class.name.demodulize.underscore
  end
end