class DropInfluencers < ActiveRecord::Migration[8.1]
  def up
    drop_table :item_influencers
    drop_table :influencers
  end

  def down
    raise ActiveRecord::IrreversibleMigration
  end
end
