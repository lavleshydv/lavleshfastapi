# Deployment Guide

## Production Deployment

### 1. Prepare Environment Variables

Create production `.env` file:

```env
# Database - Use managed PostgreSQL service
DATABASE_URL=postgresql+psycopg://user:password@db-host:5432/insightcare

# Security - CRITICAL: Generate strong secret
SECRET_KEY=<64-character-random-string>
ACCESS_TOKEN_EXPIRE_MINUTES=1440
ALGORITHM=HS256

# Frontend URL
FRONTEND_URL=https://your-domain.com

# SMTP - Use production email service
SMTP_HOST=smtp.sendgrid.net
SMTP_PORT=587
SMTP_USER=apikey
SMTP_PASSWORD=<sendgrid-api-key>
SMTP_FROM_EMAIL=noreply@your-domain.com
SMTP_FROM_NAME=InsightCare
```

### 2. Database Migration

```bash
# Run migrations
alembic upgrade head

# Backup database regularly
pg_dump insightcare > backup.sql
```

### 3. Docker Production Build

```bash
# Build images
docker-compose -f docker-compose.prod.yml build

# Start services
docker-compose -f docker-compose.prod.yml up -d

# View logs
docker-compose -f docker-compose.prod.yml logs -f
```

### 4. Platform-Specific Deployment

#### Railway.app
1. Create new project
2. Add PostgreSQL database
3. Deploy backend service from GitHub
4. Deploy frontend service
5. Set environment variables

#### Render.com
1. Create PostgreSQL database
2. Create Web Service for backend
3. Create Web Service for frontend
4. Configure build commands
5. Set environment variables

#### AWS EC2
1. Launch EC2 instance
2. Install Docker and Docker Compose
3. Clone repository
4. Configure environment
5. Run docker-compose up

### 5. Security Checklist

- [ ] Change SECRET_KEY to strong random value
- [ ] Use HTTPS for all connections
- [ ] Enable database SSL
- [ ] Configure firewall rules
- [ ] Set up regular backups
- [ ] Enable rate limiting
- [ ] Use environment-specific CORS origins
- [ ] Rotate credentials regularly

### 6. Monitoring

- Set up health check monitoring at `/api/health`
- Monitor response times
- Track error rates
- Set up log aggregation (e.g., CloudWatch, Datadog)
- Configure alerts for failures

### 7. Performance Optimization

- Enable database connection pooling
- Use CDN for static assets
- Enable response caching where appropriate
- Optimize database queries
- Scale horizontally as needed
