class Program < ApplicationRecord
  has_many :cohorts, dependent: :destroy
end
