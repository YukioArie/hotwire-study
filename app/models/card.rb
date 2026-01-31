class Card < ApplicationRecord
  belongs_to :board, touch: true
  belongs_to :column

  scope :ordered, -> { order(:position) }
end
