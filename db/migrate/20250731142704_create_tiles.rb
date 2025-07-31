class CreateTiles < ActiveRecord::Migration[7.1]
  def change
    create_table :tiles do |t|
      t.integer :x
      t.integer :y
      t.string :tile_type
      t.references :game_session, null: false, foreign_key: true

      t.timestamps
    end
  end
end
