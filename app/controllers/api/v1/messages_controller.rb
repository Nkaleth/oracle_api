module Api
  module V1
    class MessagesController < BaseController
      before_action :set_conversation
      before_action :set_message, only: %i[ show update destroy ]

      # GET /api/v1/conversations/:conversation_id/messages
      def index
        @messages = @conversation.messages
                                 .includes(:snippets, :feedback)
                                 .order(created_at: :asc)

        # @pagy, @data_messages = pagy(@messages) ## Correct his line to obtain de desired quantity of items
        render json: @messages, each_serializer: MessageSerializer
      end

      # GET /api/v1/conversations/:conversation_id/messages
      def show
        render json: @message
      end

      # POST /api/v1/conversations/:conversation_id/messages/:message_id
      def create
        # idempotency_key = params[:client_id]
        idempotency_key = request.headers["Idempotency-Key"]

        request_count = Kredis.counter("idempotency:#{idempotency_key}", expires_in: 24.hours).increment

        if request_count == 1
          @message = @conversation.messages.new(message_params)
          @message.client_id = request.headers["Idempotency-Key"]

          @message.save!
          AiChatJob.perform_later(@conversation.id)
          render json: @message, status: :created
        else
          render json: { status: "already_processing" }, status: :accepted
        end
      end

      # PATCH/PUT /api/v1/messages/1
      def update
        if @message.update(message_params)
          render json: @message
        else
          render json: @message.errors, status: :unprocessable_content
        end
      end

      # DELETE /api/v1/messages/1
      def destroy
        @message.destroy!
      end

      private
        # Use callbacks to share common setup or constraints between actions.
        def set_conversation
          @conversation = Current.user.conversations.find(params.expect(:conversation_id))
        end

        def set_message
          @message = @conversation.messages.find(params.expect(:id))
        end

        # Only allow a list of trusted parameters through.
        def message_params
          params.expect(message: [ :role, :content ])
        end
    end
  end
end
