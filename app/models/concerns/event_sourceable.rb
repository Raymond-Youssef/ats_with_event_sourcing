
module EventSourceable
  extend ActiveSupport::Concern

  included do
    has_many :events, as: :eventable, dependent: :destroy, class_name: '::Event'

    def update_status!(status, **metadata)
      new_event = self.class.statuses_map[status]
      raise ArgumentError, "Invalid status: #{status}" unless new_event

      new_event.create!(eventable: self, metadata:)
    end

    def status = latest_event&.status || default_status

    def metadata = latest_event&.metadata || {}

    def latest_event = events.first

    def default_status
      raise NotImplementedError, "#{self.class} must implement the default_status method"
    end

    def self.statuses_map
      raise NotImplementedError, "#{self} must implement the statuses_map method"
    end
  end
end