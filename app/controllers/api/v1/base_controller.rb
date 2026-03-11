module Api
  module V1
    class BaseController < ActionController::API
      before_action :authenticate_user!

      private

      def authenticate_user!
        header = request.headers["Authorization"]
        # El formato suele ser: "Bearer eyJhbGci..."
        token = header.split(" ").last if header.present?

        decoded = JwtService.decode(token)

        if decoded
          Current.user = User.find_by(id: decoded[:user_id])
        end

        render json: { error: "Acceso no autorizado. Token inválido o ausente." }, status: :unauthorized unless Current.user
      end
    end
  end
end
