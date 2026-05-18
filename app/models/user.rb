class User < ApplicationRecord
  validates :username, :email, :password, presence: true
  validates :username, length: { in: 4..20 }, uniqueness: true
  validates :password, length: { in: 6..20 }
  validates :email,
            format: { with: URI::MailTo::EMAIL_REGEXP },
            uniqueness: true
end
