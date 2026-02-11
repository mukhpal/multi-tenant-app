class EnableRlsOnEmployees < ActiveRecord::Migration[7.2]
  def up
    execute <<~SQL
      ALTER TABLE employees ENABLE ROW LEVEL SECURITY;

      DROP POLICY IF EXISTS employees_tenant_isolation ON employees;

      CREATE POLICY employees_tenant_isolation
        ON employees
        USING (tenant_id::text = current_setting('app.tenant_id', true));
    SQL
  end

  def down
    execute <<~SQL
      DROP POLICY IF EXISTS employees_tenant_isolation ON employees;
      ALTER TABLE employees DISABLE ROW LEVEL SECURITY;
    SQL
  end
end
