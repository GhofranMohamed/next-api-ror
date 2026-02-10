class User < ApplicationRecord
  belongs_to :cohort, optional: true
  has_many :courses, dependent: :destroy

  validates :name, presence: true
  validates :email, presence: true, uniqueness: true
end
