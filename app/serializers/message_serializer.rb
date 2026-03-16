class MessageSerializer < ActiveModel::Serializer
  cache key: "message", expires_in: 24.hours
  attributes :id, :content, :role, :created_at

  attribute :is_bot

  def is_bot
    object.role == "assistant"
  end

  has_many :snippets
  has_one :feedback
end
