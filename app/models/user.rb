class User < ApplicationRecord
  has_secure_password
  has_many :sessions, dependent: :destroy
  has_many :conversations, dependent: :destroy

  normalizes :email_address, with: ->(e) { e.strip.downcase }

  validates :email_address, presence: true, uniqueness: { case_sensitive: false }, length: { maximum: 50 }, format: { with: ConstantData::VALID_EMAIL_REGEX }, if: :method_name?
end
