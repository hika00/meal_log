class Meal < ApplicationRecord
  belongs_to :user

  validates :name, :recorded_on, :meal_type, presence: true
  validates :protein, :fat, :carb, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true
  validates :calories, numericality: { only_integer: true, greater_than_or_equal_to: 0 }, allow_nil: true
end
