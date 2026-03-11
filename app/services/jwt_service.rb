class JwtService
  SECRET_KEY = Rails.application.credentials.jwt_secret_key

  def self.encode(payload, exp = 24.hours.from_now)
    payload[:exp] = exp.to_i
    JWT.encode(payload, SECRET_KEY, "HS256")
  end

  def self.decode(token)
    body = JWT.decode(token, SECRET_KEY, true, { algorithm: "HS256" }[0]) ## [0] porque ahí está el payload, en [1] está el header
    HashWithIndifferentAccess.new(body)
  rescue JWT::DecodeError
    nil
  end
end
