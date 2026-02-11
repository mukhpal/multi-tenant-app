# app/controllers/application_controller.rb
class ApplicationController < ActionController::API
  before_action :apply_rls_tenant!

  private

  def apply_rls_tenant!
    return unless Current.tenant_id.present?

    ActiveRecord::Base.connection.execute(
      ActiveRecord::Base.send(:sanitize_sql_array,
        ["SELECT set_config('app.tenant_id', ?, true)", Current.tenant_id.to_s]
      )
    )
  end
end
