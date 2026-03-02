class Conversation < ApplicationRecord
  belongs_to :user
  belongs_to :system_prompt

  has_many :messages, dependent: :destroy
  has_many :contexts, dependent: :destroy

  validates :title, presence: true
end
