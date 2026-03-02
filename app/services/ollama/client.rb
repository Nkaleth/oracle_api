module Ollama
 class Client
  BASE_URL = ENV["LOCAL_OLLAMA_BASE_URL"]

  def initialize
    @conn = Faraday.new(url = LOCAL_OLLAMA_BASE_URL) do |f|
      f.request :json
      f.response :json
    end
  end

  def chat(messages)
    response = @conn.post("chat") do |req|
      req.body = {
        model: "deepseek-coder-v2",
        messages: messages,
        stream: false
      }
    end

    response.body
  end
 end
end
