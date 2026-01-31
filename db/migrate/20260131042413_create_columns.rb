class CreateColumns < ActiveRecord::Migration[8.1]
  def change
    create_table :columns do |t|
      t.references :board, null: false, foreign_key: true
      t.string :color, null: false, default: "#ffffff"
      t.string :name, null: false, default: ""
      t.integer :position, null: false, default: 0

      t.timestamps
    end
  end
end
