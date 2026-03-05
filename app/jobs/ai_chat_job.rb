class AiChatJob < ApplicationJob
  queue_as :default

  def perform(conversation_id)
    conversation = Conversation.find(conversation_id)

    AiChatService.new(conversation).call
  end
end
