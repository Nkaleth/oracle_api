class AiChatService
  def initialize(conversation)
    @conversation = conversation
    @client = Ollama::Client.new
  end

  def call
    payload = []

    payload << {
      role: "system", content: @conversation.system_prompt.content
    }


    @conversation.messages.each do |msg|
      payload << {
        role: msg.role, content: msg.content
      }
    end

    api_response = @client.chat(payload)

    assistant_message = api_response["message"]

    role = assistant_message["role"]
    content = assistant_message["content"]

    @conversation.messages.create!(
      role: role,
      content: content
    )

    content
  end
end
