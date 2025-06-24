Fabricator(:application) do
  job
  candidate_name { Faker::Name.name }
end