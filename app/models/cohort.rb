class Cohort < ApplicationRecord
  has_many :users

  validates :name, presence: true

  # Returns users in this cohort ordered by their average course progress descending.
  # Each returned record has an `avg_progress` attribute (float) accessible.
  def users_with_progress_desc
    users
      .left_joins(:courses)
      .select('users.*, COALESCE(AVG(courses.progress), 0) AS progress')
      .group('users.id')
      .order('progress DESC')
  end
end
