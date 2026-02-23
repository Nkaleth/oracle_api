class CreateContexts < ActiveRecord::Migration[8.1]
  def change
    create_table :contexts do |t|
      t.string :file_name,        null: false
      t.text :file_content,       null: false
      t.references :conversation, null: false, foreign_key: true

      t.timestamps
    end
  end
end
