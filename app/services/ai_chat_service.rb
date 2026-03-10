class AiChatService
  class ApiError < StandardError; end

  def initialize(conversation)
    @conversation = conversation
    @client = Ollama::Client.new
  end

  def call
    payload = build_payload

    begin
      api_response = @client.chat(payload)
      raise ApiError, "Ollama no respondió correctamente" unless api_response["message"]
    rescue => e
      Rails.logger.error "Error en AiChatService: #{e.message}"
      raise ApiError, e.message
    end

    assistant_message = api_response["message"]

    @conversation.messages.create!(
      role: assistant_message["role"],
      content: assistant_message["content"]
    )
  end

  private

  def build_payload
    payload = [ { role: "system", content: @conversation.system_prompt.content } ]

    @conversation.messages.order(:created_at).each do |msg|
      payload << { role: msg.role, content: msg.content }
    end

    payload
  end
end
