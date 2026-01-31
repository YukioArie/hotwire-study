class Column < ApplicationRecord
  belongs_to :board, touch: true
  has_many :cards, dependent: :destroy

  scope :ordered, -> { order(:position) }
end
