class CreateEducationalTables < ActiveRecord::Migration[8.0]
  def change
    create_table :people do |t|
      t.string   :name,               null: false
      t.string   :surname,            null: false
      t.date     :birth_date
      t.integer  :number_of_children, default: 0
      t.decimal  :time_for_each_child, precision: 10, scale: 2
      t.timestamps
    end

    create_table :customers, id: false do |t|
      t.string :customer_id, null: false
      t.string :name,    null: false
      t.string :surname, null: false
      t.string :country
    end
    execute "ALTER TABLE customers ADD PRIMARY KEY (customer_id)"

    create_table :products do |t|
      t.string  :name,  null: false
      t.decimal :price, precision: 10, scale: 2
    end

    create_table :orders do |t|
      t.string  :customer_id
      t.integer :product_id
      t.integer :quantity,  null: false
      t.decimal :spend,     precision: 10, scale: 2
      t.string  :buyer
      t.date    :order_date
    end

    create_table :circle_stocks do |t|
      t.string  :model,      null: false
      t.string  :model_type, null: false
      t.decimal :stock_value, precision: 10, scale: 2
    end
  end
end
