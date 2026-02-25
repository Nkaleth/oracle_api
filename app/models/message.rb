class Message < ApplicationRecord
  belongs_to :conversation
  has_many :snippets, dependent: :destroy
  has_one :feedback, dependent: :destroy

  enum :role, { system: "system", user: "user", assistant: "assistant" }
  validates :role, presence: true
  validates :content, presence: true
end
