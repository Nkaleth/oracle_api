class CreateSystemPrompts < ActiveRecord::Migration[8.1]
  def change
    create_table :system_prompts do |t|
      t.string :name, null: false
      t.string :slug, null: false
      t.text :content, null: false
      t.text :description

      t.timestamps
    end
    add_index :system_prompts, :slug, unique: true
  end
end
