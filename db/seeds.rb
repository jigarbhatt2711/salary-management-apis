Employee.destroy_all

500.times do
  Employee.create!(
    full_name: Faker::Name.name,
    job_title: Faker::Job.title,
    country: Faker::Address.country,
    salary: rand(45000..150000)
  )
end

puts "Seeded 500 random employees."
