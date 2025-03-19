class ChangeTypeToClassification < ActiveRecord::Migration[8.0]
  def change
    rename_column :animals, :type, :classification
  end
end
