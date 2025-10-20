class CreateInvoices < ActiveRecord::Migration[8.0]
  def change
    create_table :invoices do |t|
      t.references :user, null: false, foreign_key: true
      t.references :event, null: false, foreign_key: true
      t.decimal :amount, precision: 10, scale: 2, null: false
      t.string :currency, limit: 3, default: 'EUR'
      t.string :payment_status, null: false, default: 'pending'
      t.timestamp :paid_at

      t.timestamps
    end

    add_check_constraint :invoices, "currency IN ('EUR', 'USD')", name: "currency_check"
    add_check_constraint :invoices, "payment_status IN ('pending', 'paid', 'failed', 'refunded')", name: "payment_status_check"
  end
end


