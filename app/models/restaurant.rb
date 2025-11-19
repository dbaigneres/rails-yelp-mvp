class Restaurant < ApplicationRecord

  has_many :reviews, dependent: :destroy

  CATEGORIES = %w[chinese italian japanese french belgian]

  validates :name, presence: true
  validates :address, presence: true
  validates :category, presence: true, inclusion: { in: CATEGORIES }
  validates :phone_number, allow_blank: true, format: { with: /\A[\d +().-]+\z/, message: "invalid" }
end
