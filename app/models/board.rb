class Board < ApplicationRecord
  broadcasts_refreshes
  has_many :columns, dependent: :destroy
end
