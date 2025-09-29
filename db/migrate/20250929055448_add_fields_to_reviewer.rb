class AddFieldsToReviewer < ActiveRecord::Migration[8.0]
  def change
    add_column :reviewers, :free, :boolean, default: false
    add_column :reviewers, :available, :boolean, default: false
    add_column :reviewers, :slug, :string, null: false
    add_column :reviewers, :weight, :integer
    add_column :reviewers, :randomize_options, :boolean
  end
end
