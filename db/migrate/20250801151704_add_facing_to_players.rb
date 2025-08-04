class AddFacingToPlayers < ActiveRecord::Migration[7.1]
  def change
    add_column :players, :facing, :string
  end
end
