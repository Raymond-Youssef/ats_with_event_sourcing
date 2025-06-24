Fabricator(:job) do
  name { Faker::Job.title }
  description 'What an amazing job!'
end