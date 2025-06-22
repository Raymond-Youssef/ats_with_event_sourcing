# frozen_string_literal: true

class Application::Event::Interview < Event

  validates :interview_date, presence: true
  validate :validate_interview_datetime

  def interview_date = metadata['interview_date']

  private

  def validate_interview_datetime
    return unless interview_date.present?

    begin
      parsed_date = DateTime.parse(interview_date)

      if parsed_date < DateTime.current
        errors.add(:interview_date, "date must be in the future")
      end
    rescue ArgumentError
      errors.add(:interview_date, "date must be a valid datetime")
    end
  end
end