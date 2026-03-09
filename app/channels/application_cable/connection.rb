module ApplicationCable
  class Connection < ActionCable::Connection::Base
    identified_by :current_user

    def connect
      set_current_user || reject_unauthorized_connection
    end

    private
      def set_current_user
        token = request.params[:token]

        begin
          decoded_token = JWT.decode(token, Rails.application.credentials.jwt_secret_key, true, { algorithm: "HS256" })
          payload = decoded_token.first

          self.current_user = User.find(payload["user_id"])
        rescue
          nil
        end
      end
  end
end
