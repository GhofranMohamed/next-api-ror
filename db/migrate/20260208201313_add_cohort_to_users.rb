class AddCohortToUsers < ActiveRecord::Migration[8.1]
  def change
    add_reference :users, :cohort, null: false, foreign_key: true
  end
end
