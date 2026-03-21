module Ollama
 class Client
    def initialize
      @conn = Faraday.new(url = ENV["LOCAL_OLLAMA_BASE_URL"]) do |f|
        f.request :json
        f.response :json
      end
    end

    def chat(messages)
      response = @conn.post("chat") do |req|
        req.body = {
          # model: "deepseek-coder-v2",
          model: "qwen3-unsloth:latest",
          messages: messages,
          stream: false
        }
      end

      response.body
    end

    def get_models
      response = @conn.get("api/tags")
      response.body
    end
 end
end
