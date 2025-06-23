class Api::V1::ApplicationsController < ApplicationController
  def index
    applications = Application.from_activated_jobs
    render json: ApplicationSerializer.collection(applications), status: :ok
  end
end
