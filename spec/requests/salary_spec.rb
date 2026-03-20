require 'rails_helper'

RSpec.describe "Salary Calculation API", type: :request do
  let!(:employee_india) { create(:employee, country: "India", salary: 5000) }
  let!(:employee_us) { create(:employee, country: "United States", salary: 6000) }
  let!(:employee_other) { create(:employee, country: "Germany", salary: 7000) }

  # Helper to parse JSON responses
  def json
    JSON.parse(response.body)
  end

  describe "GET /employees/:id/salary" do
    context "when employee exists in India" do
      before { get "/employees/#{employee_india.id}/salary" }

      it "calculates TDS 10% and net salary" do
        expect(response).to have_http_status(:ok)
        expect(json["gross_salary"]).to eq(employee_india.salary)
        expect(json["deductions"]).to eq((employee_india.salary * 0.10).round(2))
        expect(json["net_salary"]).to eq((employee_india.salary * 0.90).round(2))
      end
    end

    context "when employee exists in United States" do
      before { get "/employees/#{employee_us.id}/salary" }

      it "calculates TDS 12% and net salary" do
        expect(response).to have_http_status(:ok)
        expect(json["deductions"]).to eq((employee_us.salary * 0.12).round(2))
        expect(json["net_salary"]).to eq((employee_us.salary * 0.88).round(2))
      end
    end

    context "when employee exists in other countries" do
      before { get "/employees/#{employee_other.id}/salary" }

      it "returns net salary equal to gross (no deductions)" do
        expect(response).to have_http_status(:ok)
        expect(json["deductions"]).to eq(0)
        expect(json["net_salary"]).to eq(employee_other.salary)
      end
    end

    context "when employee does not exist" do
      before { get "/employees/0/salary" }

      it "returns status code 404" do
        expect(response).to have_http_status(:not_found)
      end
    end
  end
end
