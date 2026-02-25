class Snippet < ApplicationRecord
  belongs_to :message

  validates :language, presence: true
  validates :code, presence: true
end
