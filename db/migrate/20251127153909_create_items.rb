class CreateItems < ActiveRecord::Migration[7.2]
  def change
    create_table :items do |t|
      t.string :name
      t.references :gift_list, null: false, foreign_key: true
      t.text :description
      t.integer :likes_count, default: 0

      t.timestamps
    end
  end
end
