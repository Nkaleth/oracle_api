class AddSystemPromptToConversations < ActiveRecord::Migration[8.1]
  def change
    add_reference :conversations, :system_prompt, null: false, foreign_key: true
  end
end
