class CreateMatches < ActiveRecord::Migration[6.1]
  def change
    create_table :matches do |t|
      t.integer :stage, null: false
      t.integer :slot, null: false
      t.string :group_letter
      t.references :home_team, foreign_key: {to_table: :teams}
      t.references :away_team, foreign_key: {to_table: :teams}
      t.string :home_source
      t.string :away_source
      t.datetime :kickoff_at
      t.integer :home_score
      t.integer :away_score
      t.references :winner_team, foreign_key: {to_table: :teams}
      t.boolean :finished, null: false, default: false
      t.timestamps
    end

    add_index :matches, [:stage, :slot], unique: true
    add_index :matches, :kickoff_at
  end
end
