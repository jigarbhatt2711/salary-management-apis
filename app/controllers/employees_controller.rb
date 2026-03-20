class EmployeesController < ApplicationController
  before_action :set_employee, only: [ :show, :update, :destroy, :salary ]

  def index
    render json: Employee.all
  end

  def show
    render json: @employee
  end

  def create
    employee = Employee.new(employee_params)
    if employee.save
      render json: employee, status: :created
    else
      render json: employee.errors, status: :unprocessable_content
    end
  end

  def update
    if @employee.update(employee_params)
      render json: @employee
    else
      render json: @employee.errors, status: :unprocessable_content
    end
  end

  def destroy
    @employee.destroy
    head :no_content
  end

  def salary
    gross = @employee.salary
    deductions = case @employee.country
    when "India"
      (gross * 0.10).round(2)
    when "United States"
      (gross * 0.12).round(2)
    else
      0
    end
    net_salary = (gross - deductions).round(2)

    render json: {
      employee_id: @employee.id,
      full_name: @employee.full_name,
      country: @employee.country,
      gross_salary: gross,
      deductions: deductions,
      net_salary: net_salary
    }
  end

  def metrics
    if params[:country].present?
      # Strip whitespace and handle case-insensitivity
      country_query = params[:country].to_s.strip.downcase

      # Get min,max and avg salary of specified country
      stats = Employee.where("LOWER(country) = ?", country_query)
                      .group(:country)
                      .select("MIN(salary) as min, MAX(salary) as max, AVG(salary) as avg, country")
                      .take

      if stats.present?
        render json: {
          country: stats.country,
          min_salary: stats.min,
          max_salary: stats.max,
          avg_salary: stats.avg.to_f.round(2)
        }
      else
        render json: { error: "No records found for country: #{params[:country]}" }, status: :not_found
      end
    elsif params[:job_title].present?
      # Strip whitespace and handle case-insensitivity
      job_query = params[:job_title].to_s.strip.downcase

      # Find one record to get the "correctly cased" job title
      job_title = Employee.where("LOWER(job_title) = ?", job_query).pick(:job_title)

      if job_title
        avg_salary = Employee.where(job_title: job_title).average(:salary)
        render json: {
          job_title: job_title,
          avg_salary: avg_salary.to_f.round(2)
        }
      else
        render json: { error: "No records found for job title: #{params[:job_title]}" }, status: :not_found
      end
    else
      render json: { error: "Please provide a country or job_title parameter" }, status: :bad_request
    end
  end

  private

  def set_employee
    @employee = Employee.find_by(id: params[:id])
    render json: { error: "Not Found" }, status: :not_found unless @employee
  end

  def employee_params
    params.require(:employee).permit(:full_name, :job_title, :country, :salary)
  end
end
