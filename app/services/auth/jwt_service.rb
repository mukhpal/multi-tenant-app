# app/services/auth/jwt_service.rb
module Auth
  class JwtService
    SECRET = ENV.fetch("JWT_SECRET") { "dev_secret_change_me" }
    ALG = "HS256"

    def self.encode(payload, exp: 24.hours.from_now)
      payload = payload.merge("exp" => exp.to_i)
      JWT.encode(payload, SECRET, ALG)
    end

    def self.decode(token)
      decoded, = JWT.decode(token, SECRET, true, { algorithm: ALG })
      decoded
    rescue JWT::ExpiredSignature
      raise Unauthorized, "Token expired"
    rescue JWT::DecodeError
      raise Unauthorized, "Invalid token"
    end

    class Unauthorized < StandardError; end
  end
end
