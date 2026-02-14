# MSWD Laguna Web Application

A comprehensive digital platform for the Municipal Social Welfare and Development Office - Laguna Main Office, supporting multi-branch operations, digital service delivery, and AI-powered assistance.

## 🎯 Features

### Core Functionality
- **Multi-Branch Management**: Centralized system supporting all municipalities in Laguna
- **Digital Department Forms**: Paperless application processing across all MSWD services
- **Real-time Status Tracking**: Live updates on application status
- **Shared Ledger System**: Transparent financial tracking and reporting
- **AI-Powered Chatbot**: Intelligent assistance using LLM and NLP
- **Public Portal**: Citizen-facing website for information and services
- **Admin Dashboard**: Comprehensive management interface

### Service Departments
1. Child and Youth Welfare
2. Family and Community Welfare
3. Elderly and PWD Services
4. Crisis and Emergency Assistance
5. Livelihood Program and Skills Development

### Security & Compliance
- Role-Based Access Control (RBAC)
- JWT Authentication
- Audit Logging
- Data Privacy Compliance (Philippine LGU standards)
- Secure Document Management

## 🏗️ Architecture

```
mswd-laguna/
├── backend/                 # FastAPI backend
│   ├── app/
│   │   ├── api/            # API endpoints
│   │   ├── core/           # Core functionality
│   │   ├── models/         # Database models
│   │   ├── services/       # Business logic
│   │   ├── schemas/        # Pydantic schemas
│   │   └── utils/          # Utilities
│   ├── alembic/            # Database migrations
│   └── tests/              # Backend tests
├── frontend/               # React frontend
│   ├── src/
│   │   ├── components/     # React components
│   │   ├── pages/          # Page components
│   │   ├── services/       # API services
│   │   ├── store/          # State management
│   │   └── utils/          # Utilities
│   └── public/             # Static assets
├── ai-chatbot/             # AI chatbot service
│   ├── models/             # LLM models
│   ├── training/           # Training data
│   └── api/                # Chatbot API
├── shared/                 # Shared utilities
└── deployment/             # Deployment configs
```

## 🚀 Quick Start

### Prerequisites
- Python 3.10+
- Node.js 18+
- PostgreSQL 14+
- Docker & Docker Compose (optional)

### Environment Setup

1. **Clone the repository**
```bash
git clone <repository-url>
cd mswd-laguna
```

2. **Backend Setup**
```bash
cd backend
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate
pip install -r requirements.txt
cp .env.example .env
# Edit .env with your configuration
alembic upgrade head
python -m app.main
```

3. **Frontend Setup**
```bash
cd frontend
npm install
cp .env.example .env.local
# Edit .env.local with your configuration
npm run dev
```

4. **AI Chatbot Setup**
```bash
cd ai-chatbot
python -m venv venv
source venv/bin/activate
pip install -r requirements.txt
cp .env.example .env
python -m app.main
```

### Docker Deployment

```bash
docker-compose up -d
```

## 📚 API Documentation

Once the backend is running, visit:
- Swagger UI: `http://localhost:8000/docs`
- ReDoc: `http://localhost:8000/redoc`

## 🔐 User Roles

| Role | Description | Permissions |
|------|-------------|-------------|
| **Super Admin** | Main Office Administrator | Full system access |
| **Branch Admin** | Municipal Branch Head | Branch management |
| **MSWD Staff** | Service Officers | Service-specific access |
| **Public User** | Citizens/Beneficiaries | View and apply for services |

## 🗄️ Database Schema

The system uses PostgreSQL with the following key tables:
- `users` - User authentication and profiles
- `branches` - Municipal branch offices
- `departments` - MSWD service departments
- `applications` - Service applications
- `beneficiaries` - Beneficiary records
- `ledger_entries` - Financial transactions
- `audit_logs` - System activity logs

## 🤖 AI Chatbot

The chatbot supports:
- Multi-language (English, Tagalog)
- Intent recognition for MSWD services
- Form filling assistance
- FAQ responses
- Service eligibility checking
- Document requirement guidance

### Training the Chatbot

```bash
cd ai-chatbot
python train.py --data training/mswd_data.json
```

## 🔧 Configuration

### Backend Configuration (`backend/.env`)
```env
DATABASE_URL=postgresql://user:password@localhost:5432/mswd_db
SECRET_KEY=your-secret-key
ENVIRONMENT=development
CORS_ORIGINS=http://localhost:3000
```

### Frontend Configuration (`frontend/.env.local`)
```env
VITE_API_URL=http://localhost:8000
VITE_CHATBOT_URL=http://localhost:8001
```

## 📊 Monitoring & Logging

- **Application Logs**: `/logs/app.log`
- **Audit Logs**: Database table `audit_logs`
- **Error Tracking**: Integrated with Sentry (optional)

## 🧪 Testing

### Backend Tests
```bash
cd backend
pytest tests/ -v --cov=app
```

### Frontend Tests
```bash
cd frontend
npm run test
```

## 📦 Deployment

### Production Deployment

1. Update environment variables for production
2. Build frontend: `npm run build`
3. Set up SSL certificates
4. Configure reverse proxy (Nginx)
5. Set up database backups
6. Configure monitoring

See `deployment/README.md` for detailed instructions.

## 🛡️ Security

- All passwords are hashed using bcrypt
- JWT tokens with refresh mechanism
- HTTPS enforced in production
- SQL injection prevention via ORM
- XSS protection
- CSRF tokens
- Rate limiting
- Input validation and sanitization

## 📝 License

This project is proprietary software developed for MSWD Laguna Main Office.

## 👥 Support

For technical support or questions:
- Email: support@mswdlaguna.gov.ph
- Phone: (049) XXX-XXXX

## 🤝 Contributing

This is an internal government project. Contributions are managed by the development team.

## 📅 Version History

- **v1.0.0** (2024-02) - Initial release
  - Multi-branch management
  - Digital forms system
  - Shared ledger
  - AI chatbot
  - Public portal

## 🙏 Acknowledgments

- MSWD Laguna Main Office
- Provincial Government of Laguna
- Department of Social Welfare and Development (DSWD)
