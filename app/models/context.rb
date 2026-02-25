class Context < ApplicationRecord
  belongs_to :conversation

  validates :file_name, presence: true
  validates :file_content, presence: true
end
