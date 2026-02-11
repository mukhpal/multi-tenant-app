module Authenticatable
  extend ActiveSupport::Concern

  included do
    rescue_from ::Auth::JwtService::Unauthorized, with: :render_unauthorized
  end

  def authenticate!
    header = request.headers["Authorization"].to_s
    token = header.start_with?("Bearer ") ? header.delete_prefix("Bearer ").strip : nil
    raise ::Auth::JwtService::Unauthorized, "Missing token" if token.blank?

    claims = ::Auth::JwtService.decode(token)

    Current.tenant_id = claims.fetch("tenant_id")
    Current.user_id   = claims["user_id"]
    Current.role      = claims["role"]

    true
  end

  private

  def render_unauthorized(ex)
    render json: { error: ex.message }, status: :unauthorized
  end
end
