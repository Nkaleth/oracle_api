class Message < ApplicationRecord
  belongs_to :conversation
  has_many :snippets, dependent: :destroy
  has_one :feedback, dependent: :destroy
end
