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
      render json: employee.errors, status: :unprocessable_entity
    end
  end

  def update
    if @employee.update(employee_params)
      render json: @employee
    else
      render json: @employee.errors, status: :unprocessable_entity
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

  private

  def set_employee
    @employee = Employee.find_by(id: params[:id])
    render json: { error: "Not Found" }, status: :not_found unless @employee
  end

  def employee_params
    params.require(:employee).permit(:full_name, :job_title, :country, :salary)
  end
end
