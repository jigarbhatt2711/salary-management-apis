# spec/factories/employees.rb
FactoryBot.define do
  factory :employee do
    full_name { Faker::Name.name }          # e.g., "Alice Johnson"
    job_title { Faker::Job.title }          # e.g., "Software Engineer"
    country { Faker::Address.country }      # e.g., "United States"
    salary { Faker::Number.between(from: 30000, to: 1500000) } # realistic salary
  end
end
