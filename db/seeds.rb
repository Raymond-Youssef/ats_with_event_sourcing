# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

job_1 = Job.find_or_create_by!(name: 'Software Engineer') do |job|
  job.description = 'Develop and maintain software applications.'
end
job_1.update_status!(:activated)
# the latest status of job_1 should be "activated"

application_1 = job_1.applications.create!(candidate_name: 'Raymond Youssef')
application_1.update_status!(:interview, interview_date: '2025-08-01')
application_1.update_status!(:note, content: 'Such a great candidate!')
application_1.update_status!(:hired, hire_date: '2025-10-01')
# the latest status of application_1 should be "hired" because the last event is a hired event

application_2 = job_1.applications.create!(candidate_name: 'Christophe Bartell')
application_2.update_status!(:interview, interview_date: '2025-08-15')
application_2.update_status!(:note, content: 'not a great fit!')
# application_2 should have a status of "interview" because the last event is an interview

job_2 = Job.find_or_create_by!(name: 'Data Scientist') do |job|
  job.description = 'Analyze and interpret complex data to help inform business decisions.'
end

job_2.update_status!(:activated)
job_2.update_status!(:deactivated)
# the latest status of job_2 should be "deactivated" because the last event is a deactivated event

# should have a status of "applied" because the job is deactivated and the application has no events
job_2.applications.create!(candidate_name: 'John Doe')



