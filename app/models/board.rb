class Board < ApplicationRecord
  broadcasts_refreshes
  has_many :columns, dependent: :destroy
  has_many :cards, dependent: :destroy
end
