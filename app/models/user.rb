class User < ApplicationRecord
  has_many :meals, dependent: :destroy
  has_one :goal, dependent: :destroy

  validates :email, :encrypted_password, :name, presence: true

end
