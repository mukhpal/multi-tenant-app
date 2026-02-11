# app/models/current.rb
class Current < ActiveSupport::CurrentAttributes
  attribute :tenant_id, :user_id, :role
end
