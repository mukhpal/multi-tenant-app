class HealthController < ApplicationController
  def index
    render json: {
      status: "ok",
      service: "rls_demo_api",
      time: Time.now.utc.iso8601
    }
  end
end
