class CreateSessions < ActiveRecord::Migration[8.0]
  def change
    create_table :sessions do |t|
      t.references :customer, foreign_key: true
      t.references :admin, foreign_key: true
      t.string :ip_address
      t.string :user_agent
      t.timestamps
    end
  end
end