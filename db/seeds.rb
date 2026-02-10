# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
# db/seeds.rb

puts "🌱 Cleaning database..."
# Order matters! Delete children (Courses) before parents (Users/Classes)
Course.destroy_all
User.destroy_all
Cohort.destroy_all

puts "✨ Creating Classes..."
# Create 3 dummy classes
cohort_a = Cohort.create!(name: "Full Stack Cohort A")
cohort_b = Cohort.create!(name: "Backend Cohort B")

classes = [cohort_a, cohort_b]

puts "👤 Creating Users & Assigning Courses..."

# Create 20 Users
20.times do |i|
  # 1. Create the User and assign to a RANDOM class
  user = User.create!(
    name: "Random Student #{i + 1}",
    email: "student#{i + 1}@example.com",
    image: "https://robohash.org/#{i}?set=set2&size=200x200", # Random avatar image
    # Pick a random class from our array
    cohort: classes.sample 
  )

  # 2. Assign 1 or 2 Random Courses to this User
  # (Since 'Course' belongs to 'User', we create it through the user)
  
  topics = ["Ruby on Rails", "React", "Postgres", "System Design", "Docker"]
  
  rand(1..2).times do
    user.courses.create!(
      title: topics.sample,
      progress: rand(0..100) # Random progress 0-100%
    )
  end
end

puts "✅ Done!"
puts "Created #{Cohort.count} Classes"
puts "Created #{User.count} Users"
puts "Created #{Course.count} Courses"
