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
          decoded_token = JwtService.decode(token)
          payload = decoded_token

          self.current_user = User.find(payload["user_id"])
        rescue => e
          puts "DEBUG: Error en la conexión del cable: #{e.message}"
          nil
        end
      end
  end
end
