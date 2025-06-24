require 'rails_helper'

RSpec.describe Api::V1::JobsController, type: :controller do
  describe 'GET #index' do
    let!(:activated_job) do
      Fabricate(:job).tap { |job| job.update_status!(:activated) }
    end
    let!(:deactivated_job) { Fabricate(:job) }

    let!(:deactivated_job_with_events) do
      Fabricate(:job).tap do |job|
        job.update_status!(:activated)
        job.update_status!(:deactivated)
      end
    end

    def response_body = @response_body ||= JSON.parse(response.body)

    it 'lists all jobs' do
      get :index

      expect(response).to have_http_status(:ok)

      expect(response_body.length).to eq(3)

      expect(response_body.map { _1['id']}).to match([activated_job.id, deactivated_job.id, deactivated_job_with_events.id])
    end

    context 'with applications stats' do
      before do
        # For activated job
        Fabricate.times(2, :hired_application, job: activated_job)
        Fabricate.times(3, :rejected_application, job: activated_job)
        Fabricate.times(1, :application, job: activated_job)

        # For deactivated job
        Fabricate.times(3, :hired_application, job: deactivated_job)
        Fabricate(:rejected_application, job: deactivated_job).tap do |application|
          application.update_status!(:note, content: 'This makes sure the application is still considered rejected ')
        end
        Fabricate.times(2, :application, job: deactivated_job)
      end

      it 'returns jobs with applications stats' do
        get :index

        expect(response_body).to match([
                                         {
                                            'id' => activated_job.id,
                                            'name' => activated_job.name,
                                            'status' => 'activated',
                                            'hired_candidates_count' => 2,
                                            'rejected_candidates_count' => 3,
                                            'ongoing_applications_count' => 1
                                         },
                                         {
                                            'id' => deactivated_job.id,
                                            'name' => deactivated_job.name,
                                            'status' => 'deactivated',
                                            'hired_candidates_count' => 3,
                                            'rejected_candidates_count' => 1,
                                            'ongoing_applications_count' => 2
                                         },
                                         {
                                            'id' => deactivated_job_with_events.id,
                                            'name' => deactivated_job_with_events.name,
                                            'status' => 'deactivated',
                                            'hired_candidates_count' => 0,
                                            'rejected_candidates_count' => 0,
                                            'ongoing_applications_count' => 0
                                         }
                                       ])
      end

    end
  end
end

