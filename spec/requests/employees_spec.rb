require 'rails_helper'

RSpec.describe "Employees API", type: :request do
  let!(:employees) { create_list(:employee, 5) } # 5 dynamic employees
  let(:employee_id) { employees.first.id }

  # Helper to parse JSON responses
  def json
    JSON.parse(response.body)
  end

  # GET /employees
  describe "GET /employees" do
    before { get "/employees" }

    it "returns all employees" do
      expect(response).to have_http_status(:ok)
      expect(json.size).to eq(5)
    end
  end

  # GET /employees/:id
  describe "GET /employees/:id" do
    context "when the employee exists" do
      before { get "/employees/#{employee_id}" }

      it "returns the employee" do
        expect(response).to have_http_status(:ok)
        expect(json["id"]).to eq(employee_id)
      end
    end

    context "when the employee does not exist" do
      let(:employee_id) { 0 }
      before { get "/employees/#{employee_id}" }

      it "returns status code 404" do
        expect(response).to have_http_status(:not_found)
      end
    end
  end

  # POST /employees
  describe "POST /employees" do
    let(:valid_attributes) do
      {
        employee: {
          full_name: Faker::Name.name,
          job_title: Faker::Job.title,
          country: Faker::Address.country,
          salary: Faker::Number.between(from: 3000, to: 15000)
        }
      }
    end

    context "when request is valid" do
      before { post "/employees", params: valid_attributes }

      it "creates an employee" do
        expect(response).to have_http_status(:created)
        expect(json["full_name"]).to eq(valid_attributes[:employee][:full_name])
      end
    end

    context "when request is invalid" do
      before { post "/employees", params: { employee: { full_name: "" } } }

      it "returns status code 422" do
        expect(response).to have_http_status(:unprocessable_content)
      end
    end
  end

  # PATCH /employees/:id
  describe "PATCH /employees/:id" do
    let(:valid_attributes) { { employee: { job_title: "Updated Title" } } }

    context "when employee exists" do
      before { patch "/employees/#{employee_id}", params: valid_attributes }

      it "updates the employee" do
        expect(response).to have_http_status(:ok)
        expect(json["job_title"]).to eq("Updated Title")
      end
    end

    context "when employee does not exist" do
      let(:employee_id) { 0 }
      before { patch "/employees/#{employee_id}", params: valid_attributes }

      it "returns status code 404" do
        expect(response).to have_http_status(:not_found)
      end
    end
  end

  # DELETE /employees/:id
  describe "DELETE /employees/:id" do
    context "when employee exists" do
      before { delete "/employees/#{employee_id}" }

      it "returns status code 204" do
        expect(response).to have_http_status(:no_content)
      end
    end

    context "when employee does not exist" do
      let(:employee_id) { 0 }
      before { delete "/employees/#{employee_id}" }

      it "returns status code 404" do
        expect(response).to have_http_status(:not_found)
      end
    end
  end
end
