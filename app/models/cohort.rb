class Cohort < ApplicationRecord
  belongs_to :program
  has_many :students
  has_many :coaches
end
