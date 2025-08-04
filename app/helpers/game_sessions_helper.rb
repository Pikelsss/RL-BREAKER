module GameSessionsHelper
  def tile_content(x, y)
    return image_tag('characters/player.png', class: "w-full h-full object-contain") if @player&.x == x && @player&.y == y
    return "👾" if @enemy&.x == x && @enemy&.y == y

    tile = @tiles.find { |t| t.x == x && t.y == y }
    tile&.tile_type == "wall" ? "#" : "."
  end
end
  