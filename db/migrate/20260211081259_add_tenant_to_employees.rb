class AddTenantToEmployees < ActiveRecord::Migration[7.2]
  def change
    add_reference :employees, :tenant, null: false, foreign_key: true
    add_index :employees, [:tenant_id, :created_at]
  end
end
