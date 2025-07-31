class GameSession < ApplicationRecord
  has_many :tiles, dependent: :destroy
  has_one :player, dependent: :destroy
  has_one :enemy, dependent: :destroy
end
