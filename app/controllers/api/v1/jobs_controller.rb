class Api::V1::JobsController < ApplicationController
  def index
    applications = Job.all
    render json: JobSerializer.collection(applications), status: :ok
  end
end
