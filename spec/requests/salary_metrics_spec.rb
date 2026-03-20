require 'rails_helper'

RSpec.describe "Salary Metrics API", type: :request do
  let!(:india_emp1) { Employee.create!(full_name: "Aarav", country: "India", job_title: "Developer", salary: 50000) }
  let!(:india_emp2) { Employee.create!(full_name: "Aditi", country: "India", job_title: "Manager", salary: 100000) }
  let!(:us_emp)     { Employee.create!(full_name: "John", country: "United States", job_title: "Developer", salary: 80000) }

  describe "GET /employees/metrics" do
    context "when country parameter is provided" do
      it "returns stats and handles messy input (case and spaces)" do
        get "/employees/metrics", params: { country: "  inDiA  " }

        expect(response).to have_http_status(:ok)
        json = JSON.parse(response.body)

        # This will now pass because stats.country returns "India" from DB
        expect(json["country"]).to eq("India")
        expect(json["min_salary"]).to eq(50000)
        expect(json["max_salary"]).to eq(100000)
        expect(json["avg_salary"]).to eq(75000.0)
      end
    end

    context "when job_title parameter is provided" do
      it "returns average salary and handles messy input" do
        get "/employees/metrics", params: { job_title: "  dEVeloper  " }

        expect(response).to have_http_status(:ok)
        json = JSON.parse(response.body)

        # This will now pass because job_title variable returns "Developer" from DB
        expect(json["job_title"]).to eq("Developer")
        expect(json["avg_salary"]).to eq(65000.0)
      end
    end

    context "when no parameters are provided" do
      it "returns a 400 bad request" do
        get "/employees/metrics"

        expect(response).to have_http_status(:bad_request)
        expect(JSON.parse(response.body)["error"]).to eq("Please provide a country or job_title parameter")
      end
    end

    context "when a parameter is provided but no records match" do
      it "returns a 404 not found for unknown country" do
        get "/employees/metrics", params: { country: "Atlantis" }

        expect(response).to have_http_status(:not_found)
        # matches: "No records found for country: Atlantis"
        expect(JSON.parse(response.body)["error"]).to include("No records found for country")
      end

      it "returns a 404 not found for unknown job title" do
        get "/employees/metrics", params: { job_title: "Astronaut" }

        expect(response).to have_http_status(:not_found)
        # matches: "No records found for job title: Astronaut"
        expect(JSON.parse(response.body)["error"]).to include("No records found for job title")
      end
    end
  end
end
