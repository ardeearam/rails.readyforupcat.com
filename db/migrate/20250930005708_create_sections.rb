class CreateSections < ActiveRecord::Migration[8.0]
  def change
    create_table :sections do |t|
      t.references :reviewer, null: false, foreign_key: true
      t.string :name
      t.text :description
      t.string :slug
      t.integer :order
      t.text :instructions_html

      t.timestamps
    end
  end
end
