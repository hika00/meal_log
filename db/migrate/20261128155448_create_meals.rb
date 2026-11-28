class CreateMeals < ActiveRecord::Migration[7.2]
  def change
    create_table :meals do |t|
      t.references :user, null: false, foreign_key: true
      t.date :recorded_on
      t.time :eaten_at
      t.integer :meal_type
      t.string :name
      t.float :protein
      t.float :fat
      t.float :carb
      t.integer :calories

      t.timestamps
    end
  end
end
