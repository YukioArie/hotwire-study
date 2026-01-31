class CreateCards < ActiveRecord::Migration[8.1]
  def change
    create_table :cards do |t|
      t.references :board, null: false, foreign_key: true
      t.references :column, null: false, foreign_key: true
      t.string :title, null: false, default: ""
      t.integer :position, null: false, default: 0

      t.timestamps
    end
  end
end
