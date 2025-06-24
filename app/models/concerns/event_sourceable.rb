
module EventSourceable
  extend ActiveSupport::Concern

  included do
    has_many :events, as: :eventable, dependent: :destroy, class_name: '::Event'
    has_one :latest_event, class_name: '::Event', as: :eventable

    scope :filter_by_status, ->(status) {
      event_tracker = fetch_event_tracker!(status)
      includes(:latest_event).where(events: { type: event_tracker.name })
    }

    def update_status!(status, **metadata)
      event_tracker = self.class.fetch_event_tracker!(status)

      event_tracker.create!(eventable: self, metadata:)
    end

    def status = latest_event&.status || default_status

    def self.fetch_event_tracker!(status)
      event_tracker = statuses_map[status]
      raise ArgumentError, "Invalid status: #{status}" unless event_tracker

      event_tracker
    end

    def default_status
      raise NotImplementedError, "#{self.class} must implement the default_status method"
    end

    def self.statuses_map
      raise NotImplementedError, "#{self} must implement the statuses_map method"
    end
  end
end