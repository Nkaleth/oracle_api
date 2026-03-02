class SystemPrompt < ApplicationRecord
  has_many :conversations

  validates :name, :slug, :content, presence: true
  validates :slug, uniqueness: true
end
