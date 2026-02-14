# MSWD Laguna - API Documentation

## Base URL

```
Development: http://localhost:8000/api/v1
Production: https://api.mswdlaguna.gov.ph/api/v1
```

## Authentication

All protected endpoints require JWT authentication. Include the token in the Authorization header:

```
Authorization: Bearer <access_token>
```

## Response Format

### Success Response

```json
{
  "success": true,
  "data": { ... },
  "message": "Optional message"
}
```

### Error Response

```json
{
  "success": false,
  "error": {
    "code": 400,
    "message": "Error message",
    "details": { ... }
  }
}
```

## Endpoints

### Authentication

#### POST /auth/register
Register a new user

**Request:**
```json
{
  "email": "user@example.com",
  "username": "username",
  "password": "SecurePass123!",
  "first_name": "Juan",
  "last_name": "Dela Cruz",
  "middle_name": "Santos",
  "phone_number": "09171234567"
}
```

**Response:**
```json
{
  "success": true,
  "data": {
    "id": 1,
    "email": "user@example.com",
    "username": "username",
    "first_name": "Juan",
    "last_name": "Dela Cruz",
    "role": "public_user",
    "created_at": "2024-02-14T10:30:00Z"
  }
}
```

#### POST /auth/login
Login with credentials

**Request:**
```json
{
  "username": "username",
  "password": "SecurePass123!"
}
```

**Response:**
```json
{
  "success": true,
  "data": {
    "access_token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
    "refresh_token": "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...",
    "token_type": "bearer",
    "expires_in": 1800
  }
}
```

#### GET /auth/me
Get current user information (requires authentication)

**Response:**
```json
{
  "success": true,
  "data": {
    "id": 1,
    "email": "user@example.com",
    "username": "username",
    "first_name": "Juan",
    "last_name": "Dela Cruz",
    "role": "public_user",
    "branch_id": null,
    "is_active": true
  }
}
```

### Branches

#### GET /branches
List all branches

**Query Parameters:**
- None

**Response:**
```json
{
  "success": true,
  "data": [
    {
      "id": 1,
      "name": "MSWD Main Office",
      "code": "MAIN",
      "municipality": "Santa Cruz",
      "address": "Provincial Capitol, Santa Cruz, Laguna",
      "phone_number": "049-123-4567",
      "email": "main@mswdlaguna.gov.ph",
      "is_active": true,
      "is_main_office": true
    }
  ]
}
```

#### POST /branches
Create a new branch (Super Admin only)

**Request:**
```json
{
  "name": "MSWD Calamba Branch",
  "code": "CALAMBA",
  "municipality": "Calamba City",
  "address": "City Hall, Calamba, Laguna",
  "phone_number": "049-234-5678",
  "email": "calamba@mswdlaguna.gov.ph"
}
```

#### GET /branches/{branch_id}
Get branch by ID

#### PUT /branches/{branch_id}
Update branch (Admin only)

#### DELETE /branches/{branch_id}
Deactivate branch (Super Admin only)

### Users

#### GET /users
List users with pagination (Admin only)

**Query Parameters:**
- `page` (int): Page number (default: 1)
- `page_size` (int): Items per page (default: 20, max: 100)
- `role` (string): Filter by role
- `branch_id` (int): Filter by branch
- `is_active` (bool): Filter by status

**Response:**
```json
{
  "success": true,
  "data": [
    {
      "id": 1,
      "username": "jdelacruz",
      "email": "juan@example.com",
      "first_name": "Juan",
      "last_name": "Dela Cruz",
      "role": "mswd_staff",
      "branch_id": 1,
      "is_active": true
    }
  ],
  "pagination": {
    "total": 50,
    "page": 1,
    "page_size": 20,
    "total_pages": 3
  }
}
```

#### GET /users/{user_id}
Get user by ID

#### PUT /users/{user_id}
Update user information

#### POST /users/{user_id}/change-password
Change user password

**Request:**
```json
{
  "current_password": "OldPass123!",
  "new_password": "NewPass123!"
}
```

### Applications

#### POST /applications
Create new application

**Request:**
```json
{
  "department_id": 1,
  "service_type": "Financial Assistance",
  "service_category": "Medical",
  "form_data": {
    "purpose": "Medical treatment",
    "amount_requested": 5000,
    "details": "..."
  },
  "beneficiary_id": 10,
  "requested_amount": 5000
}
```

#### GET /applications
List applications with filters

**Query Parameters:**
- `page`, `page_size`: Pagination
- `status`: Filter by status
- `department_id`: Filter by department
- `date_from`, `date_to`: Date range

#### GET /applications/{application_id}
Get application by ID

#### PUT /applications/{application_id}
Update application

#### POST /applications/{application_id}/status
Update application status

**Request:**
```json
{
  "status": "approved",
  "remarks": "Application approved by department head"
}
```

### Beneficiaries

#### POST /beneficiaries
Register new beneficiary

**Request:**
```json
{
  "first_name": "Maria",
  "last_name": "Santos",
  "date_of_birth": "1985-05-15",
  "address_line1": "123 Main St",
  "barangay": "Barangay 1",
  "municipality": "Santa Cruz",
  "province": "Laguna",
  "phone_number": "09171234567",
  "is_pwd": false,
  "is_senior_citizen": false
}
```

#### GET /beneficiaries
List beneficiaries

#### GET /beneficiaries/{beneficiary_id}
Get beneficiary by ID

#### PUT /beneficiaries/{beneficiary_id}
Update beneficiary information

### Ledger

#### POST /ledger
Create ledger entry (Admin only)

**Request:**
```json
{
  "transaction_type": "disbursement",
  "transaction_date": "2024-02-14",
  "amount": 5000,
  "branch_id": 1,
  "beneficiary_name": "Juan Dela Cruz",
  "service_type": "Medical Assistance",
  "funding_source": "municipal_fund",
  "approved_by": "Jane Doe",
  "approved_by_position": "MSWD Officer",
  "description": "Medical assistance for hospitalization"
}
```

#### GET /ledger
List ledger entries (Public for transparent entries)

**Query Parameters:**
- `page`, `page_size`: Pagination
- `branch_id`: Filter by branch
- `transaction_type`: Filter by type
- `date_from`, `date_to`: Date range

## Rate Limiting

API requests are limited to 60 requests per minute per IP address.

## Error Codes

- `400` - Bad Request
- `401` - Unauthorized
- `403` - Forbidden
- `404` - Not Found
- `422` - Validation Error
- `429` - Too Many Requests
- `500` - Internal Server Error

## Pagination

All list endpoints support pagination:

```
GET /endpoint?page=1&page_size=20
```

Response includes pagination metadata:

```json
{
  "success": true,
  "data": [...],
  "pagination": {
    "total": 100,
    "page": 1,
    "page_size": 20,
    "total_pages": 5
  }
}
```

## Interactive Documentation

Visit the interactive API documentation:
- Swagger UI: `/api/v1/docs`
- ReDoc: `/api/v1/redoc`
