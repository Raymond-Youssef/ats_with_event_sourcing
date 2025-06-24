Fabricator(:application) do
  job
  candidate_name { Faker::Name.name }
end

Fabricator(:hired_application, from: :application) do
  after_create do |application|
    application.update_status!(:hired, hire_date: 2.week.from_now.to_date)
  end
end

Fabricator(:rejected_application, from: :application) do
  after_create do |application|
    application.update_status!(:rejected)
  end
end

Fabricator(:interview_application, from: :application) do
  after_create do |application|
    application.update_status!(:interview, interview_date: 1.week.from_now.to_date)
  end
end