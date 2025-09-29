class CreateReviewers < ActiveRecord::Migration[8.0]
  def change
    create_table :reviewers do |t|
      t.string :name
      t.text :description_html
      t.string :subtitle

      t.timestamps
    end
  end
end
