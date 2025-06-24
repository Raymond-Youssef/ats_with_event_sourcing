require 'rails_helper'

RSpec.describe Api::V1::ApplicationsController, type: :controller do
  describe 'GET #index' do
    let!(:activated_job) do
      Fabricate(:job).tap do |job|
        job.update_status!(:activated)
      end
    end
    let!(:deactivated_job) { Fabricate(:job) }

    def response_body = @response_body ||= JSON.parse(response.body)

    context 'when there are applications from activated jobs' do
      let!(:interview_application_from_activated_job) do
        Fabricate(:application, job: activated_job).tap do |application|
          application.update_status!(:interview, interview_date: 1.week.from_now.to_date)
          application.update_status!(:note, content: 'Such a great candidate!')
          application.update_status!(:note, content: 'Not so great after all..')
        end
      end

      let!(:hired_application_from_activated_job) do
        Fabricate(:application, job: activated_job).tap do |application|
          application.update_status!(:hired, hire_date: 2.week.from_now.to_date)
        end
      end

      let!(:app_from_deactivated_job) { Fabricate(:application, job: deactivated_job) }

      it 'returns applications only from activated jobs' do
        get :index

        expect(response).to have_http_status(:ok)

        expect(response_body.length).to eq(2)

        candidate_names = response_body.map { _1['candidate_name'] }

        expect(candidate_names).not_to include(app_from_deactivated_job.candidate_name)
      end

      it 'includes all required fields in response' do
        get :index

        expect(response_body).to match([{
                                               'id' => interview_application_from_activated_job.id,
                                               'job_name' => activated_job.name,
                                               'candidate_name' => interview_application_from_activated_job.candidate_name,
                                               'status' => 'interview',
                                               'notes_count' => 2,
                                               'last_interview_date' => 1.week.from_now.strftime('%Y-%m-%d')
                                             },
                                             {
                                               'id' => hired_application_from_activated_job.id,
                                               'job_name' => activated_job.name,
                                               'candidate_name' => hired_application_from_activated_job.candidate_name,
                                               'status' => 'hired',
                                               'notes_count' => 0,
                                               'last_interview_date' => nil
                                             }]
                                    )
      end
    end

    context 'when there are no activated jobs' do
      let!(:activated_job) { nil }

      it 'returns empty array' do
        get :index

        expect(response).to have_http_status(:ok)
        expect(response_body).to eq([])
      end
    end

    context 'when activated job has no applications' do
      it 'returns empty array' do
        get :index

        expect(response).to have_http_status(:ok)
        expect(response_body).to eq([])
      end
    end
  end
end
