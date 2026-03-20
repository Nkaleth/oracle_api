class Message < ApplicationRecord
  belongs_to :conversation
  has_many :snippets, dependent: :destroy
  has_one :feedback, dependent: :destroy

  enum :role, { system: "system", user: "user", assistant: "assistant" }
  validates :role, presence: true
  validates :content, presence: true

  after_create_commit :broadcast_to_conversation

  attr_accessor :client_id

  private

  def broadcast_to_conversation
    ActionCable.server.broadcast(
      "conversation_#{conversation_id}",
      {
        id: id,
        client_id: client_id,
        content: content,
        role: role,
        created_at: created_at
      }
    )
  end
end
