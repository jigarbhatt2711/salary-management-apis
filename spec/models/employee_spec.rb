require 'rails_helper'

RSpec.describe Employee, type: :model do
  it "is invalid without a full name" do
    emp = Employee.new(job_title: "Developer", country: "US", salary: 1000)
    expect(emp).not_to be_valid
    expect(emp.errors[:full_name]).to include("can't be blank")
  end

  it "is invalid without a job title" do
    emp = Employee.new(full_name: "Alice", country: "US", salary: 1000)
    expect(emp).not_to be_valid
    expect(emp.errors[:job_title]).to include("can't be blank")
  end

  it "is invalid without a country" do
    emp = Employee.new(full_name: "Alice", job_title: "Developer", salary: 1000)
    expect(emp).not_to be_valid
    expect(emp.errors[:country]).to include("can't be blank")
  end

  it "is invalid without a salary" do
    emp = Employee.new(full_name: "Alice", job_title: "Developer", country: "US")
    expect(emp).not_to be_valid
    expect(emp.errors[:salary]).to include("can't be blank")
  end
end
