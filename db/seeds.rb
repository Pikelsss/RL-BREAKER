# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

base = GameSession.create!(name: "Home Base")

10.times do |y|
  10.times do |x|
    Tile.create!(
      x: x,
      y: y,
      tile_type: "floor", # all walkable
      game_session: base
    )
  end
end

# Place the player at center
Player.create!(x: 5, y: 5, game_session: base)
Enemy.create!(x: 7, y: 5, game_session: base)
