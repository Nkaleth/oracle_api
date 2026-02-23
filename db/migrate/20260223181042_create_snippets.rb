class CreateSnippets < ActiveRecord::Migration[8.1]
  def change
    create_table :snippets do |t|
      t.string :language, null: false
      t.text :code,       null: false
      t.references :message, null: false, foreign_key: true

      t.timestamps
    end
  end
end
