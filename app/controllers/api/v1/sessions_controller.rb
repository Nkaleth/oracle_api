module Api
  module V1
    class SessionsController < BaseController
      skip_before_action :authenticate_user!, only: :create

      def create
        user_params = params.expect(user: [ :email_address, :password ])

        user = User.authenticate_by(user_params)

        if user
          token = JwtService.encode(user_id: user.id)
          render json: {
            message: "Login exitoso",
            token: token,
            user: { id: user.id, email: user.email_address }
          }, status: :ok
        else
          render json: { error: "Credenciales inválidas" }, status: :unauthorized
        end
      end
    end
  end
end
