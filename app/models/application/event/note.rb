# frozen_string_literal: true

class Application::Event::Note < Event

  validates :content, presence: true

  def content = metadata['content']
end