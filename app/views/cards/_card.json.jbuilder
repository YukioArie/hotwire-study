json.extract! card, :id, :board_id, :column_id, :title, :position, :created_at, :updated_at
json.url card_url(card, format: :json)
