class Goal < ApplicationRecord
  belongs_to :user

  validates :target_protein, :target_fat, :target_carb, :target_calories,
    presence: true,
    numericality:  {only_integer: true, greater_than_or_equal_to: 0 }
end
