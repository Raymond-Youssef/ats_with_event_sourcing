# frozen_string_literal: true

class Application::Event::Hired < Event

  validates :hire_date, presence: true
  validate :validate_hire_datetime

  def hire_date = metadata['hire_date']

  private

  def validate_hire_datetime
    return unless hire_date.present?

    begin
      DateTime.parse(hire_date)
    rescue ArgumentError
      errors.add(:hire_date, "date must be a valid datetime")
    end
  end
end