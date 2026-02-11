class Tenant < ApplicationRecord
    has_many :employees, dependent: :destroy
end
