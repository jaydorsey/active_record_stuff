class CreateAccounts < ActiveRecord::Migration[8.1]
  def change
    create_table :accounts do |t|
      t.string :account_number
      t.belongs_to :supplier, null: true

      t.timestamps
    end
  end
end
