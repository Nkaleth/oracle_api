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
        ActiveRecord::Base.transaction do
          @conversation = Current.user.conversations.new(conversation_params)
          @conversation.title = params[:message_content].to_s.truncate(30)

          prompt = SystemPrompt.find(params[:system_prompt_id])
          @conversation.system_prompt = prompt
          @conversation.save!

          @conversation.messages.create!(
            role: "user",
            content: params[:message_content]
          )
        end

        render json: @conversation, status: :created
      rescue ActiveRecord::RecordInvalid => e
        render json: { errors: e.message }, status: :unprocessable_entity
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
          params.expect(conversation: [ :system_prompt_id, :message_content ])
        end
    end
  end
end
