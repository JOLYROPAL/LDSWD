# MSWD Laguna - System Architecture

## Overview

The MSWD Laguna platform is built as a modern, scalable web application with a microservices-oriented architecture.

## Architecture Diagram

```
┌─────────────────────────────────────────────────────────┐
│                    Client Layer                         │
├─────────────────────────────────────────────────────────┤
│  Web Browser (React + TypeScript)                       │
│  - Public Portal                                         │
│  - Admin Dashboard                                       │
│  - Mobile Responsive                                     │
└──────────────────┬──────────────────────────────────────┘
                   │
                   │ HTTPS/REST API
                   │
┌──────────────────▼──────────────────────────────────────┐
│              Application Layer                           │
├─────────────────────────────────────────────────────────┤
│  API Gateway (FastAPI)                                   │
│  - Authentication & Authorization                        │
│  - Request Validation                                    │
│  - Rate Limiting                                         │
│  - Error Handling                                        │
└──────┬──────────────────────────────┬───────────────────┘
       │                              │
       │                              │
┌──────▼──────────┐           ┌──────▼──────────────────┐
│  Backend API    │           │   AI Chatbot Service    │
│  (FastAPI)      │           │   (FastAPI + LLM)       │
│                 │           │                         │
│  - REST API     │           │  - NLP Processing       │
│  - Business     │           │  - Intent Detection     │
│    Logic        │           │  - Context Management   │
│  - CRUD Ops     │           │  - OpenAI Integration   │
│  - File Upload  │           │                         │
└──────┬──────────┘           └──────┬──────────────────┘
       │                              │
       │                              │
┌──────▼──────────────────────────────▼───────────────────┐
│               Data & Cache Layer                         │
├─────────────────────────────────────────────────────────┤
│  PostgreSQL                    Redis                     │
│  - User Data                   - Session Cache           │
│  - Applications                - Rate Limiting           │
│  - Beneficiaries               - Chatbot Context         │
│  - Ledger                                                │
│  - Audit Logs                                            │
└─────────────────────────────────────────────────────────┘
```

## Technology Stack

### Frontend
- **Framework**: React 18 with TypeScript
- **State Management**: Zustand
- **Routing**: React Router v6
- **Data Fetching**: TanStack Query (React Query)
- **Forms**: React Hook Form + Zod
- **Styling**: Tailwind CSS
- **Build Tool**: Vite
- **Icons**: Lucide React

### Backend
- **Framework**: FastAPI (Python 3.10+)
- **ORM**: SQLAlchemy 2.0 (Async)
- **Migrations**: Alembic
- **Validation**: Pydantic v2
- **Authentication**: JWT (python-jose)
- **Password Hashing**: bcrypt
- **Task Queue**: Celery
- **Testing**: Pytest

### AI Chatbot
- **Framework**: FastAPI
- **LLM**: OpenAI GPT-4
- **NLP**: LangChain
- **Vector Store**: FAISS (for embeddings)
- **Context**: Redis

### Database
- **Primary**: PostgreSQL 14+
- **Cache**: Redis 7
- **Features Used**:
  - JSON columns for flexible data
  - Full-text search
  - Indexing for performance
  - Transactions for data integrity

### Infrastructure
- **Containerization**: Docker
- **Orchestration**: Docker Compose
- **Web Server**: Nginx (production)
- **SSL**: Let's Encrypt
- **CI/CD**: GitHub Actions (recommended)

## Core Components

### 1. Authentication & Authorization

**JWT-based authentication with role-based access control (RBAC)**

Roles:
- `super_admin`: Full system access
- `branch_admin`: Branch management
- `mswd_staff`: Service processing
- `public_user`: Service requests

Token Flow:
1. User logs in with credentials
2. Server validates and returns access + refresh tokens
3. Client stores tokens securely
4. Tokens included in subsequent requests
5. Server validates token and checks permissions

### 2. Branch Management

Multi-tenant architecture supporting:
- Main office + municipal branches
- Branch-specific data isolation
- Centralized reporting
- Cross-branch analytics

### 3. Application Processing

Workflow:
```
Draft → Submitted → Under Review → Verified → Approved → Released → Completed
                                            ↓
                                         Rejected
```

Features:
- Dynamic form generation
- Document upload/download
- Status tracking
- Staff notes
- Email notifications
- Audit trail

### 4. Financial Ledger

Transparent financial tracking:
- All disbursements recorded
- Public visibility (configurable)
- Multi-source funding tracking
- Audit trail
- Export capabilities

### 5. AI Chatbot

**Intent-based conversation system**

Capabilities:
- Multi-language (English, Tagalog)
- Service information
- Eligibility checking
- Form assistance
- FAQ responses
- Context retention

Architecture:
```
User Input → Intent Classification → Context Retrieval → LLM Processing → Response
```

### 6. Audit Logging

All critical actions logged:
- User authentication
- Data modifications
- Status changes
- Document access
- Admin actions

Log fields:
- User ID
- Action type
- Resource affected
- Timestamp
- IP address
- Old/new values

## Data Models

### Core Entities

1. **User**: Authentication and profile
2. **Branch**: Municipal office locations
3. **Department**: Service departments
4. **Application**: Service requests
5. **Beneficiary**: Service recipients
6. **Ledger Entry**: Financial transactions
7. **Document**: File uploads
8. **Audit Log**: Activity tracking

### Relationships

- User → Branch (many-to-one)
- User → Department (many-to-one)
- Application → User (applicant, many-to-one)
- Application → Beneficiary (many-to-one)
- Application → Department (many-to-one)
- Application → Documents (one-to-many)
- Ledger Entry → Branch (many-to-one)
- Audit Log → User (many-to-one)

## Security Measures

### Authentication
- JWT with short expiration
- Refresh token mechanism
- Password strength requirements
- Bcrypt hashing (cost factor: 12)

### Authorization
- Role-based access control
- Resource-level permissions
- Branch-level isolation

### Data Protection
- Input validation (Pydantic)
- SQL injection prevention (ORM)
- XSS protection
- CSRF tokens
- Rate limiting
- File upload restrictions

### Network Security
- HTTPS only in production
- CORS configuration
- Security headers
- Firewall rules

### Audit & Compliance
- Complete audit trail
- Data privacy compliance
- Access logging
- Regular security audits

## Performance Optimization

### Caching
- Redis for session data
- API response caching
- Static asset caching

### Database
- Proper indexing
- Query optimization
- Connection pooling
- Async operations

### Frontend
- Code splitting
- Lazy loading
- Asset optimization
- CDN for static files

### API
- Pagination for large datasets
- Field selection
- Async processing for heavy tasks
- Background jobs for emails/reports

## Scalability

### Horizontal Scaling
- Stateless API design
- Load balancer ready
- Multiple backend instances
- Database replication

### Vertical Scaling
- Resource allocation
- Performance monitoring
- Bottleneck identification

## Monitoring & Logging

### Application Logs
- Structured JSON logging
- Log levels (DEBUG, INFO, WARNING, ERROR)
- Centralized log storage

### Metrics
- API response times
- Error rates
- Database query performance
- User activity

### Alerts
- Error thresholds
- Performance degradation
- Security incidents
- System health

## Disaster Recovery

### Backups
- Daily database backups
- 30-day retention
- Off-site storage
- Automated testing

### Recovery
- Database restore procedures
- Data integrity checks
- Failover procedures

## Future Enhancements

1. **Mobile Applications**: Native iOS/Android apps
2. **SMS Notifications**: Two-way SMS integration
3. **E-Signature**: Digital document signing
4. **Analytics Dashboard**: Advanced reporting
5. **Public API**: Third-party integrations
6. **Blockchain**: Transparent ledger verification
7. **Biometric Auth**: Fingerprint/face recognition
8. **Offline Mode**: Progressive Web App capabilities

## Development Workflow

```
Development → Testing → Staging → Production
     ↓           ↓         ↓          ↓
   Feature    Unit      Integration  Deploy
   Branch     Tests     Tests        Monitor
```

## API Versioning

- URL-based versioning: `/api/v1/`, `/api/v2/`
- Backward compatibility
- Deprecation notices
- Migration guides

## Documentation

- API docs: Swagger/OpenAPI
- Code comments
- Architecture diagrams
- Deployment guides
- User manuals
