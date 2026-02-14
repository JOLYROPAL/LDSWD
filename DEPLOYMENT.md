# MSWD Laguna - Deployment Guide

## Prerequisites

- Docker & Docker Compose
- PostgreSQL 14+
- Node.js 18+
- Python 3.10+
- Domain name (for production)
- SSL certificates (for production)

## Local Development Setup

### 1. Clone Repository

```bash
git clone <repository-url>
cd mswd-laguna
```

### 2. Environment Configuration

Create `.env` files for each service:

**Backend** (`backend/.env`):
```bash
cp backend/.env.example backend/.env
# Edit backend/.env with your settings
```

**Frontend** (`frontend/.env.local`):
```bash
cp frontend/.env.example frontend/.env.local
# Edit frontend/.env.local with your settings
```

**AI Chatbot** (`ai-chatbot/.env`):
```bash
cp ai-chatbot/.env.example ai-chatbot/.env
# Add your OpenAI API key
```

### 3. Start with Docker Compose

```bash
docker-compose up -d
```

This will start:
- PostgreSQL on port 5432
- Redis on port 6379
- Backend API on port 8000
- AI Chatbot on port 8001
- Frontend on port 3000

### 4. Initialize Database

```bash
# Run migrations
docker-compose exec backend alembic upgrade head

# Create initial admin user (optional)
docker-compose exec backend python scripts/create_admin.py
```

### 5. Access the Application

- Frontend: http://localhost:3000
- Backend API: http://localhost:8000
- API Docs: http://localhost:8000/api/v1/docs
- Chatbot API: http://localhost:8001

## Manual Setup (Without Docker)

### Backend

```bash
cd backend
python -m venv venv
source venv/bin/activate  # Windows: venv\Scripts\activate
pip install -r requirements.txt
cp .env.example .env
# Edit .env file
alembic upgrade head
python -m app.main
```

### Frontend

```bash
cd frontend
npm install
cp .env.example .env.local
# Edit .env.local file
npm run dev
```

### AI Chatbot

```bash
cd ai-chatbot
python -m venv venv
source venv/bin/activate
pip install -r requirements.txt
cp .env.example .env
# Edit .env file and add OpenAI API key
python -m app.main
```

## Production Deployment

### 1. Server Requirements

- Ubuntu 20.04+ or similar
- Minimum 4GB RAM
- 50GB storage
- Docker & Docker Compose installed

### 2. Production Configuration

Update environment variables for production:

- Set `ENVIRONMENT=production`
- Set `DEBUG=False`
- Use strong `SECRET_KEY` and `JWT_SECRET_KEY`
- Configure proper database credentials
- Set up proper CORS origins
- Configure SMTP for emails

### 3. SSL Certificates

Set up SSL certificates using Let's Encrypt:

```bash
sudo apt-get install certbot
sudo certbot certonly --standalone -d yourdomain.com
```

### 4. Nginx Configuration

Create Nginx configuration:

```nginx
server {
    listen 80;
    server_name yourdomain.com;
    return 301 https://$server_name$request_uri;
}

server {
    listen 443 ssl http2;
    server_name yourdomain.com;

    ssl_certificate /etc/letsencrypt/live/yourdomain.com/fullchain.pem;
    ssl_certificate_key /etc/letsencrypt/live/yourdomain.com/privkey.pem;

    # Frontend
    location / {
        proxy_pass http://localhost:3000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }

    # Backend API
    location /api {
        proxy_pass http://localhost:8000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }

    # Chatbot API
    location /chatbot {
        proxy_pass http://localhost:8001;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }
}
```

### 5. Build Production Images

```bash
# Build optimized production images
docker-compose -f docker-compose.prod.yml build

# Start services
docker-compose -f docker-compose.prod.yml up -d
```

### 6. Database Backup

Set up automatic backups:

```bash
# Create backup script
cat > /opt/mswd/backup.sh << 'EOF'
#!/bin/bash
DATE=$(date +%Y%m%d_%H%M%S)
docker-compose exec -T postgres pg_dump -U mswd_user mswd_laguna > /backups/mswd_${DATE}.sql
find /backups -name "mswd_*.sql" -mtime +30 -delete
EOF

chmod +x /opt/mswd/backup.sh

# Add to cron (daily at 2 AM)
echo "0 2 * * * /opt/mswd/backup.sh" | crontab -
```

### 7. Monitoring

Set up monitoring with:
- Application logs: `/var/log/mswd/`
- Docker logs: `docker-compose logs -f`
- System monitoring: Prometheus + Grafana (optional)

## Scaling

### Horizontal Scaling

For high-traffic scenarios:

1. **Load Balancer**: Use Nginx or HAProxy
2. **Multiple Backend Instances**:
   ```bash
   docker-compose up -d --scale backend=3
   ```
3. **Database Replication**: Set up PostgreSQL replication
4. **Redis Cluster**: For distributed caching

### Vertical Scaling

Adjust Docker resource limits in `docker-compose.yml`:

```yaml
services:
  backend:
    deploy:
      resources:
        limits:
          cpus: '2'
          memory: 4G
```

## Troubleshooting

### Database Connection Issues

```bash
# Check PostgreSQL status
docker-compose exec postgres pg_isready

# View logs
docker-compose logs postgres
```

### API Not Responding

```bash
# Check backend logs
docker-compose logs backend

# Restart service
docker-compose restart backend
```

### Frontend Build Issues

```bash
# Clear cache and rebuild
cd frontend
rm -rf node_modules dist
npm install
npm run build
```

## Security Checklist

- [ ] Change all default passwords
- [ ] Use strong secret keys
- [ ] Enable HTTPS in production
- [ ] Configure firewall (UFW)
- [ ] Set up fail2ban
- [ ] Regular security updates
- [ ] Database backups automated
- [ ] Monitor error logs
- [ ] Rate limiting enabled
- [ ] Input validation on all forms

## Maintenance

### Regular Tasks

1. **Weekly**: Check error logs
2. **Monthly**: Review security updates
3. **Quarterly**: Database optimization
4. **Yearly**: Audit user access

### Updates

```bash
# Pull latest changes
git pull origin main

# Rebuild and restart
docker-compose down
docker-compose build
docker-compose up -d

# Run migrations
docker-compose exec backend alembic upgrade head
```

## Support

For technical support:
- Email: tech@mswdlaguna.gov.ph
- Documentation: /docs
- Issue Tracker: GitHub Issues
