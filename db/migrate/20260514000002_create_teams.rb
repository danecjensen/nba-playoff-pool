class CreateTeams < ActiveRecord::Migration[6.1]
  def change
    create_table :teams do |t|
      t.string :code, null: false
      t.string :name, null: false
      t.string :group_letter, null: false
      t.integer :group_position, null: false
      t.string :flag_emoji
      t.string :confederation
      t.timestamps
    end

    add_index :teams, :code, unique: true
    add_index :teams, :name, unique: true
    add_index :teams, [:group_letter, :group_position], unique: true
  end
end
