# 📘 Salary Management API (Rails API + RSpec TDD)

This is a **Ruby on Rails API-only application** that manages employees and provides salary-related insights.

The project follows **Test-Driven Development (TDD)** using **RSpec**, ensuring clean, reliable, and maintainable code.

---

## 🚀 Tech Stack

* Ruby on Rails (API mode)
* SQLite (Database)
* RSpec (Testing framework)
* FactoryBot (Test data setup)
* Faker (Dynamic test data generation)
* RuboCop (Linting)
* Brakeman (Security scanning)

---

## 🧪 Running Tests

```bash
RAILS_ENV=test bundle exec rspec --format documentation
```

All APIs are fully tested using **RSpec request specs**.

---

## 📦 Employee CRUD APIs

### 1. Get All Employees

```
GET /employees
```

**Response:**

```json
[
  {
    "id": 1,
    "full_name": "John Doe",
    "job_title": "Developer",
    "country": "India",
    "salary": 5000
  }
]
```

---

### 2. Get Employee by ID

```
GET /employees/:id
```

* ✅ 200 OK → Employee found
* ❌ 404 Not Found → Employee not found

---

### 3. Create Employee

```
POST /employees
```

**Request:**

```json
{
  "employee": {
    "full_name": "Alice",
    "job_title": "Manager",
    "country": "India",
    "salary": 8000
  }
}
```

* ✅ 201 Created
* ❌ 422 Unprocessable Entity (validation errors)

---

### 4. Update Employee

```
PATCH /employees/:id
```

* ✅ 200 OK
* ❌ 404 Not Found

---

### 5. Delete Employee

```
DELETE /employees/:id
```

* ✅ 204 No Content
* ❌ 404 Not Found

---

## 💰 Salary Calculation API

### Get Salary Breakdown

```
GET /employees/:id/salary
```

### Deduction Rules:

| Country       | Deduction |
| ------------- | --------- |
| India         | 10% TDS   |
| United States | 12% TDS   |
| Others        | 0%        |

---

### Example Response:

```json
{
  "employee_id": 1,
  "full_name": "Alice",
  "country": "India",
  "gross_salary": 5000,
  "deductions": 500,
  "net_salary": 4500
}
```

---

## 📊 Salary Metrics API

### 1. Metrics by Country

```
GET /employees/metrics?country=India
```

### Example:

```json
{
  "country": "India",
  "min_salary": 50000,
  "max_salary": 100000,
  "avg_salary": 75000.0
}
```

---

### 2. Metrics by Job Title

```
GET /employees/metrics?job_title=Developer
```

### Example:

```json
{
  "job_title": "Developer",
  "avg_salary": 65000.0
}
```

---

### Edge Cases Handled:

* ✅ Case-insensitive input (`india`, `InDiA`, etc.)
* ✅ Extra spaces in params
* ❌ 404 when no records found
* ❌ 400 when no params provided

---

## 🧪 Testing Strategy (RSpec + TDD)

The project follows **Red → Green → Refactor**:

1. 🔴 Write failing test
2. 🟢 Implement minimal code to pass
3. 🔵 Refactor code

---

### Test Coverage Includes:

* Employee CRUD APIs
* Salary Calculation logic
* Salary Metrics endpoints
* Error handling (404, 422, 400)

---

## 🏭 Test Data

* **FactoryBot** for creating records
* **Faker** for dynamic realistic data

Example:

```ruby
create(:employee)
```

---

## ⚙️ Setup Instructions

```bash
git clone <repo_url>
cd <project>

bundle install
rails db:create db:migrate

bundle exec rspec
rails server
```

---

## 📌 Key Highlights

* ✅ Clean RESTful API design
* ✅ Fully tested with RSpec
* ✅ Follows TDD best practices
* ✅ Handles edge cases properly
* ✅ CI-ready (RuboCop + Brakeman + RSpec)

---
## 🤖 Implementation Details (AI Usage)

AI tools were used to enhance productivity, ensure best practices, and speed up development, while maintaining full understanding and control over the implementation.

#### 💡 How AI Was Used

AI was leveraged in the following areas:

**RSpec & TDD Setup**

- Generated initial RSpec request specs for CRUD and custom endpoints  
- Helped structure tests following **Red → Green → Refactor**

**API Design**

- Suggested RESTful routes and controller structure  
- Helped refine JSON responses and HTTP status codes  

**Debugging & Error Resolution**

- Fixed issues related to:
  - RuboCop formatting errors  
  - Brakeman warnings  
  - RSpec failures and edge cases  

**Test Data Generation**

- Assisted in integrating **FactoryBot + Faker** for dynamic test data  

**CI/CD Setup**

- Helped configure GitHub Actions workflow for:
  - RSpec tests  
  - RuboCop linting  
  - Brakeman security scans
---

## 👨‍💻 Author

Built as part of a **Rails API + TDD assessment**.
