class CreateGoals < ActiveRecord::Migration[7.2]
  def change
    create_table :goals do |t|
      t.references :user, null: false, foreign_key: true
      t.integer :target_protein
      t.integer :target_fat
      t.integer :target_carb
      t.integer :target_calories

      t.timestamps
    end
  end
end
