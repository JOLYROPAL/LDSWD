# MSWD Laguna - Quick Start Guide

Get up and running with the MSWD Laguna platform in minutes!

## 🚀 Prerequisites

Ensure you have the following installed:

- **Docker Desktop** (recommended) OR
- **Python 3.10+**, **Node.js 18+**, **PostgreSQL 14+**

## ⚡ Quick Start with Docker (Recommended)

### 1. Clone Repository

```bash
git clone <repository-url>
cd mswd-laguna
```

### 2. Configure Environment

```bash
# Copy example environment files
cp .env.example .env
cp backend/.env.example backend/.env
cp frontend/.env.example frontend/.env.local
cp ai-chatbot/.env.example ai-chatbot/.env

# Edit ai-chatbot/.env and add your OpenAI API key
# OPENAI_API_KEY=sk-your-openai-key-here
```

### 3. Start All Services

```bash
# Start all services
docker-compose up -d

# Wait for services to start (about 30 seconds)
docker-compose ps
```

### 4. Initialize Database

```bash
# Run migrations
docker-compose exec backend alembic upgrade head

# Seed initial data
docker-compose exec backend python scripts/seed_data.py

# Create admin user
docker-compose exec backend python scripts/create_admin.py
```

### 5. Access the Application

Open your browser and visit:

- **Frontend**: http://localhost:3000
- **Backend API**: http://localhost:8000
- **API Docs**: http://localhost:8000/api/v1/docs
- **Chatbot API**: http://localhost:8001

### 6. Login

Use the default admin credentials:

```
Username: admin
Password: Admin123!
```

**⚠️ Change the password immediately after first login!**

## 🛠️ Manual Setup (Without Docker)

### Backend Setup

```bash
# Navigate to backend directory
cd backend

# Create virtual environment
python -m venv venv

# Activate virtual environment
source venv/bin/activate  # On Windows: venv\Scripts\activate

# Install dependencies
pip install -r requirements.txt

# Copy and configure environment
cp .env.example .env
# Edit .env with your PostgreSQL connection details

# Run migrations
alembic upgrade head

# Seed data
python scripts/seed_data.py
python scripts/create_admin.py

# Start server
python -m app.main
```

Backend will run on http://localhost:8000

### Frontend Setup

```bash
# Open new terminal and navigate to frontend
cd frontend

# Install dependencies
npm install

# Copy and configure environment
cp .env.example .env.local
# Edit .env.local if needed

# Start development server
npm run dev
```

Frontend will run on http://localhost:3000

### AI Chatbot Setup

```bash
# Open new terminal and navigate to chatbot
cd ai-chatbot

# Create virtual environment
python -m venv venv
source venv/bin/activate

# Install dependencies
pip install -r requirements.txt

# Copy and configure environment
cp .env.example .env
# Add your OpenAI API key to .env

# Start chatbot service
python -m app.main
```

Chatbot will run on http://localhost:8001

## 📖 Common Tasks

### View Logs

```bash
# All services
docker-compose logs -f

# Specific service
docker-compose logs -f backend
docker-compose logs -f frontend
docker-compose logs -f chatbot
```

### Stop Services

```bash
# Stop all services
docker-compose down

# Stop and remove volumes
docker-compose down -v
```

### Restart a Service

```bash
docker-compose restart backend
docker-compose restart frontend
```

### Access Database

```bash
# Via Docker
docker-compose exec postgres psql -U mswd_user mswd_laguna

# Direct connection
psql -h localhost -U mswd_user -d mswd_laguna
```

### Run Tests

```bash
# Backend tests
docker-compose exec backend pytest tests/ -v

# Frontend tests
docker-compose exec frontend npm run test
```

### Create Database Backup

```bash
# Create backup
make backup

# Or manually
docker-compose exec postgres pg_dump -U mswd_user mswd_laguna > backup.sql
```

## 🎯 Using the Application

### For Citizens (Public Users)

1. Visit http://localhost:3000
2. Browse available services
3. Click "Register" to create an account
4. Fill in your information
5. Login with your credentials
6. Apply for services
7. Track application status

### For MSWD Staff

1. Login with staff credentials
2. Access admin dashboard at http://localhost:3000/admin
3. View pending applications
4. Process applications
5. Update statuses
6. Add staff notes
7. Generate reports

### For Administrators

1. Login with admin credentials
2. Access full admin panel
3. Manage users and branches
4. View financial ledger
5. Generate system reports
6. Monitor system activity

### Using the AI Chatbot

The chatbot is integrated into the frontend and can:
- Answer questions about MSWD services
- Guide users through applications
- Provide eligibility information
- Explain requirements
- Support English and Tagalog

## 🐛 Troubleshooting

### Database Connection Error

```bash
# Check if PostgreSQL is running
docker-compose ps postgres

# Restart database
docker-compose restart postgres

# Check logs
docker-compose logs postgres
```

### Backend Not Starting

```bash
# Check logs for errors
docker-compose logs backend

# Verify database migrations
docker-compose exec backend alembic current

# Run migrations
docker-compose exec backend alembic upgrade head
```

### Frontend Build Error

```bash
# Clear node modules and reinstall
cd frontend
rm -rf node_modules package-lock.json
npm install
```

### Port Already in Use

If you get "port already in use" errors, either:

1. Stop the service using that port
2. Change the port in docker-compose.yml

### OpenAI API Key Error

If the chatbot fails to start:

1. Verify your OpenAI API key in `ai-chatbot/.env`
2. Check your OpenAI account has API access
3. Ensure you have credits in your OpenAI account

## 📚 Next Steps

- Read the [Architecture Documentation](ARCHITECTURE.md)
- Explore the [API Documentation](API_DOCUMENTATION.md)
- Learn about [Deployment](DEPLOYMENT.md)
- Check [Security Guidelines](SECURITY.md)
- Review [Contributing Guide](CONTRIBUTING.md)

## 🆘 Getting Help

- **Documentation**: Check the `/docs` folder
- **API Docs**: http://localhost:8000/api/v1/docs
- **GitHub Issues**: Report bugs or request features
- **Email**: support@mswdlaguna.gov.ph

## 🎉 You're Ready!

You now have a fully functional MSWD Laguna platform running locally. Start exploring the features and customizing it for your needs!

## Useful Commands

```bash
# View all available commands
make help

# Start development
make dev

# Run tests
make test

# Create admin
make create-admin

# Seed database
make seed

# View logs
make logs

# Stop services
make stop

# Clean everything
make clean-all
```

Happy coding! 🚀
