class EmployeesController < ApplicationController
  include Authenticatable

  before_action :authenticate!
  before_action :apply_rls_tenant!

  def index
    # No tenant scope needed here — RLS enforces tenant isolation in Postgres
    render json: Employee.order(created_at: :desc).limit(50)
  end

  def create
    emp = Employee.create!(
      employee_params.merge(tenant_id: Current.tenant_id)
    )
    render json: emp, status: :created
  end

  private

  def employee_params
    params.require(:employee).permit(:name, :role)
  end
end
