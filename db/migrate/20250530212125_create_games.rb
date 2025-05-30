class CreateGames < ActiveRecord::Migration[8.0]
  def change
    create_table :games do |t|
      t.string :guess
      t.integer :attempt

      t.timestamps
    end
  end
end
