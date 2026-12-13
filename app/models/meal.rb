class Meal < ApplicationRecord
  belongs_to :user
  before_validation :calculate_calories

  validates :name, :recorded_on, :meal_type, presence: true
  validates :protein, :fat, :carb, numericality: { greater_than_or_equal_to: 0 }, allow_nil: true
  validates :calories, numericality: { only_integer: true, greater_than_or_equal_to: 0 }, allow_nil: true
  
  private

  def calculate_calories
    p_kcal = (protein || 0) * 4
    f_kcal = (fat || 0) * 9
    c_kcal = (carb || 0) * 4

    self.calories = (p_kcal + f_kcal +c_kcal).round
  end
end
