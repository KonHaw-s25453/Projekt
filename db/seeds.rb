# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

users = [
  { name: "Jan Kowalski", email: "jan@example.com" },
  { name: "Ola Nowak", email: "ola@example.com" },
  { name: "Piotr Zieliński", email: "piotr@example.com" }
]

interests = [
  { name: "Ruby", description: "Programowanie w Ruby" },
  { name: "Fotografia", description: "Robienie zdjęć" },
  { name: "Gry planszowe", description: "Planszówki i RPG" },
  { name: "Kolarstwo", description: "Rower i trasy" }
]

created_users = users.map { |u| User.find_or_create_by!(email: u[:email]) { |usr| usr.name = u[:name] } }
created_interests = interests.map { |i| Interest.find_or_create_by!(name: i[:name]) { |int| int.description = i[:description] } }

# Przypisania (idempotentne)
created_users[0].interests << created_interests[0] unless created_users[0].interests.exists?(created_interests[0].id)
created_users[0].interests << created_interests[2] unless created_users[0].interests.exists?(created_interests[2].id)
created_users[1].interests << created_interests[1] unless created_users[1].interests.exists?(created_interests[1].id)
created_users[2].interests << created_interests[0] unless created_users[2].interests.exists?(created_interests[0].id)
created_users[2].interests << created_interests[3] unless created_users[2].interests.exists?(created_interests[3].id)

puts "Seeds: users=#{User.count}, interests=#{Interest.count}, user_interests=#{UserInterest.count}"

# Create a moderator user
moderator = User.find_or_create_by!(email: 'moderator@example.com') do |u|
  u.name = 'Moderator'
  u.password = 'password'
  u.password_confirmation = 'password'
  u.role = 'moderator'
end

puts "Moderator created: #{moderator.email}"
