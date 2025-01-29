class CreateOrders < ActiveRecord::Migration[6.1]
  def change
    create_table :orders do |t|
      t.references :table, null: false, foreign_key: true
      t.references :user, null: false, foreign_key: true
      t.string :status
      t.decimal :total, precision: 10, scale: 2

      t.timestamps
    end
  end
end