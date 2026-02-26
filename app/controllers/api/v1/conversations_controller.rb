module Api
  module V1
    class ConversationsController < BaseController
      before_action :set_conversation, only: %i[ show update destroy ]

      # GET /api/v1/conversations
      def index
        @conversations = Current.user.conversations.order(created_at: :desc)

        render json: @conversations
      end

      # GET /api/v1/conversations/1
      def show
        render json: @conversation
      end

      # POST /api/v1/conversations
      def create
        @conversation = Current.user.conversations.build(conversation_params)

        if @conversation.save
          render json: @conversation, status: :created, location: @conversation
        else
          render json: @conversation.errors, status: :unprocessable_content
        end
      end

      # PATCH/PUT /api/v1/conversations/1
      def update
        if @conversation.update(conversation_params)
          render json: @conversation
        else
          render json: @conversation.errors, status: :unprocessable_content
        end
      end

      # DELETE /api/v1/conversations/1
      def destroy
        @conversation.destroy!
      end

      private
        # Use callbacks to share common setup or constraints between actions.
        def set_conversation
          @conversation = Current.user.conversations.find(params.expect(:id))
        end

        # Only allow a list of trusted parameters through.
        def conversation_params
          params.expect(conversation: [ :title ])
        end
    end
  end
end
