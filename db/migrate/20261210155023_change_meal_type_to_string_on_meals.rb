class ChangeMealTypeToStringOnMeals < ActiveRecord::Migration[7.2]
  def up
    change_column :meals, :meal_type, :string
  end

  def down
    change_column :meals, :meal_type, :integer
  end
end
