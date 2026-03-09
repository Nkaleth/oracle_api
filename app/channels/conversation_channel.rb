class ConversationChannel < ApplicationCable::Channel
  def subscribed
    conversation_id = params[:conversation_id]

    @conversation = current_user.conversations.find_by(id: conversation_id)


    if @conversation
      stream_from "conversation_#{@conversation.id}"
    else
      reject
    end
  end

  def unsubscribed
    stop_all_streams
  end
end
