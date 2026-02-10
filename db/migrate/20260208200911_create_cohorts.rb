class CreateCohorts < ActiveRecord::Migration[8.1]
  def change
    create_table :cohorts do |t|
      t.string :name

      t.timestamps
    end
  end
end
