class DropLegacyTables < ActiveRecord::Migration[6.1]
  def up
    drop_table :picks if table_exists?(:picks)
    drop_table :matchups if table_exists?(:matchups)
  end

  def down
    raise ActiveRecord::IrreversibleMigration
  end
end
