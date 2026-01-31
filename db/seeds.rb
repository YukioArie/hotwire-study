# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

# Clear existing data
puts "Cleaning database..."
Card.destroy_all
Column.destroy_all
Board.destroy_all

# Create a board
puts "Creating board..."
board = Board.create!(name: Faker::Company.name + " Kanban")

# Define some colors for columns
column_colors = %w[
  #ef4444 #f97316 #f59e0b #eab308 #84cc16
  #22c55e #14b8a6 #06b6d4 #3b82f6 #8b5cf6
]

# Create 10 columns with ordered positions
puts "Creating columns..."
10.times do |column_index|
  column = Column.create!(
    board: board,
    name: Faker::Marketing.buzzwords.titleize,
    position: column_index,
    color: column_colors[column_index]
  )

  # Create 10 to 20 cards for each column with ordered positions
  cards_count = rand(10..20)
  puts "  Creating #{cards_count} cards for column '#{column.name}'..."

  cards_count.times do |card_index|
    Card.create!(
      board: board,
      column: column,
      title: Faker::Lorem.sentence(word_count: rand(3..8)),
      position: card_index
    )
  end
end

puts "Seed completed!"
puts "Created: 1 board, #{Column.count} columns, #{Card.count} cards"
