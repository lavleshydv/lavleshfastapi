# InsightCare Backend Deployment Guide

## 🚀 Quick Deploy Options

### Option 1: Docker Compose (Recommended for Self-Hosting)

**Best for:** VPS, AWS EC2, DigitalOcean, your own server

```bash
# 1. Clone/upload your code to server
cd insightcare-backend

# 2. Create .env file
cat > .env << EOF
DATABASE_URL=postgresql://insightcare_user:insightcare_pass@db:5432/insightcare
SECRET_KEY=$(openssl rand -hex 32)
FRONTEND_URL=https://your-frontend-domain.com
ENVIRONMENT=production
EOF

# 3. Build and run
docker-compose up -d

# 4. Run migrations
docker-compose exec backend alembic upgrade head

# 5. Check status
docker-compose ps
docker-compose logs backend
```

**Access:** `http://your-server-ip:8000`

---

### Option 2: Railway.app (Free Tier Available)

**Best for:** Quick deployment with database included

1. **Sign up:** https://railway.app
2. **New Project → Deploy from GitHub**
3. **Add PostgreSQL:** Click "+ New" → Database → PostgreSQL
4. **Configure Environment Variables:**
   ```
   DATABASE_URL=${{Postgres.DATABASE_URL}}
   SECRET_KEY=<generate-random-32-char-string>
   FRONTEND_URL=https://your-frontend.vercel.app
   ENVIRONMENT=production
   ```
5. **Add Start Command:** `uvicorn app.main:app --host 0.0.0.0 --port $PORT`
6. **Deploy!** Railway auto-detects Python and installs requirements.txt

**URL:** Railway provides: `https://your-app.up.railway.app`

---

### Option 3: Render.com (Free Tier)

**Best for:** Simple deployment with managed database

1. **Create account:** https://render.com
2. **New → Web Service**
3. **Connect GitHub repo**
4. **Settings:**
   - **Name:** insightcare-backend
   - **Environment:** Python 3
   - **Build Command:** `pip install -r requirements.txt`
   - **Start Command:** `uvicorn app.main:app --host 0.0.0.0 --port $PORT`
5. **Add PostgreSQL:** Dashboard → New → PostgreSQL
6. **Environment Variables:**
   ```
   DATABASE_URL=<Internal-Database-URL-from-Render>
   SECRET_KEY=<generate-random-string>
   FRONTEND_URL=https://your-frontend.vercel.app
   ENVIRONMENT=production
   ```
7. **Deploy!**

**URL:** `https://your-app.onrender.com`

---

### Option 4: AWS EC2 (Production-Grade)

#### Step 1: Launch EC2 Instance

```bash
# Ubuntu 22.04 LTS, t2.small or larger
# Open ports: 22 (SSH), 80 (HTTP), 443 (HTTPS)
```

#### Step 2: Install Dependencies

```bash
# SSH into server
ssh -i your-key.pem ubuntu@your-ec2-ip

# Update system
sudo apt update && sudo apt upgrade -y

# Install Docker
curl -fsSL https://get.docker.com -o get-docker.sh
sudo sh get-docker.sh
sudo usermod -aG docker $USER
newgrp docker

# Install Docker Compose
sudo curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
sudo chmod +x /usr/local/bin/docker-compose
```

#### Step 3: Deploy Application

```bash
# Clone repo
git clone https://github.com/your-username/your-repo.git
cd your-repo/insightcare-backend

# Create production .env
nano .env
# Add your environment variables

# Build and run
docker-compose up -d

# Setup migrations
docker-compose exec backend alembic upgrade head

# Check logs
docker-compose logs -f backend
```

#### Step 4: Setup Nginx Reverse Proxy

```bash
# Install Nginx
sudo apt install nginx -y

# Create Nginx config
sudo nano /etc/nginx/sites-available/insightcare
```

Add this config:

```nginx
server {
    listen 80;
    server_name your-domain.com;

    location / {
        proxy_pass http://localhost:8000;
        proxy_http_version 1.1;
        proxy_set_header Upgrade $http_upgrade;
        proxy_set_header Connection 'upgrade';
        proxy_set_header Host $host;
        proxy_cache_bypass $http_upgrade;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
}
```

```bash
# Enable site
sudo ln -s /etc/nginx/sites-available/insightcare /etc/nginx/sites-enabled/
sudo nginx -t
sudo systemctl restart nginx
```

#### Step 5: Setup SSL with Certbot

```bash
sudo apt install certbot python3-certbot-nginx -y
sudo certbot --nginx -d your-domain.com
```

---

### Option 5: DigitalOcean App Platform

1. **Create account:** https://cloud.digitalocean.com
2. **Apps → Create App**
3. **Connect GitHub**
4. **Configure:**
   - **Type:** Web Service
   - **Run Command:** `uvicorn app.main:app --host 0.0.0.0 --port 8080`
   - **HTTP Port:** 8080
5. **Add Database:** Create PostgreSQL database (add to same project)
6. **Environment Variables:**
   ```
   DATABASE_URL=${db.DATABASE_URL}
   SECRET_KEY=<random-string>
   FRONTEND_URL=https://your-frontend.vercel.app
   ```
7. **Deploy!**

---

## 🔧 Environment Variables Reference

Required variables for production:

```bash
# Database
DATABASE_URL=postgresql://user:password@host:5432/dbname

# Security (CHANGE THESE!)
SECRET_KEY=<generate-with: openssl rand -hex 32>
ALGORITHM=HS256
ACCESS_TOKEN_EXPIRE_MINUTES=1440

# Frontend CORS
FRONTEND_URL=https://your-frontend-domain.com

# Environment
ENVIRONMENT=production

# Optional: Email (if using email verification)
SMTP_HOST=smtp.gmail.com
SMTP_PORT=587
SMTP_USER=your-email@gmail.com
SMTP_PASSWORD=<app-password>
SMTP_FROM_EMAIL=noreply@insightcare.com

# Optional: Google OAuth
GOOGLE_CLIENT_ID=your-client-id.apps.googleusercontent.com
```

---

## 📋 Pre-Deployment Checklist

- [ ] Update `SECRET_KEY` in .env (use `openssl rand -hex 32`)
- [ ] Set correct `FRONTEND_URL` for CORS
- [ ] Configure `DATABASE_URL` with production database
- [ ] Set `ENVIRONMENT=production`
- [ ] Remove or secure debug endpoints
- [ ] Run database migrations: `alembic upgrade head`
- [ ] Test health endpoint: `curl https://your-api.com/api/health`
- [ ] Setup SSL certificate (HTTPS)
- [ ] Configure domain DNS
- [ ] Setup monitoring/logging
- [ ] Configure backup strategy for database

---

## 🧪 Test Your Deployment

```bash
# Health check
curl https://your-api.com/api/health

# Expected response:
# {"status":"healthy","timestamp":"...","version":"1.0.0","database":"connected"}

# Test ML models
curl https://your-api.com/api/ml/health

# Expected:
# {"ml_available":true,"total_symptoms":131,"total_diseases":41,"models_loaded":[...]}

# Test authentication (register)
curl -X POST https://your-api.com/api/auth/register \
  -H "Content-Type: application/json" \
  -d '{"name":"Test User","email":"test@example.com","password":"Test123456"}'
```

---

## 🐛 Troubleshooting

### Container won't start

```bash
# Check logs
docker-compose logs backend

# Common issues:
# - Database not ready → increase healthcheck start-period
# - Port already in use → change port in docker-compose.yml
# - Missing ML models → ensure app/ml_module/models/ is copied
```

### Database connection failed

```bash
# Check database is running
docker-compose ps db

# Test connection
docker-compose exec backend python -c "from app.database import engine; engine.connect()"

# Check DATABASE_URL format:
# postgresql://user:pass@host:5432/dbname
```

### ML models not loading

```bash
# Check models exist
docker-compose exec backend ls -lh app/ml_module/models/

# Should see:
# random_forest_model.pkl (6.8MB)
# xgboost_model.pkl (3.1MB)
# label_encoder.pkl
```

### CORS errors from frontend

```bash
# Verify FRONTEND_URL in .env
docker-compose exec backend env | grep FRONTEND_URL

# Should match your frontend domain exactly
# Example: https://insightcare.vercel.app (no trailing slash)
```

---

## 📊 Monitoring & Maintenance

### View Logs

```bash
# Live logs
docker-compose logs -f backend

# Last 100 lines
docker-compose logs --tail=100 backend
```

### Database Backup

```bash
# Backup
docker-compose exec db pg_dump -U insightcare_user insightcare > backup_$(date +%Y%m%d).sql

# Restore
cat backup.sql | docker-compose exec -T db psql -U insightcare_user insightcare
```

### Update Application

```bash
# Pull latest code
git pull origin main

# Rebuild and restart
docker-compose up -d --build

# Run migrations
docker-compose exec backend alembic upgrade head
```

---

## 💰 Cost Estimates

| Platform         | Free Tier                | Paid Plans   |
| ---------------- | ------------------------ | ------------ |
| **Railway**      | $5 credit/month          | $5-20/month  |
| **Render**       | 750 hours/month          | $7-25/month  |
| **DigitalOcean** | $200 credit (60 days)    | $12-24/month |
| **AWS EC2**      | 750 hours/month (1 year) | $10-50/month |
| **Heroku**       | No free tier             | $7-25/month  |

**Recommendation:** Start with Railway or Render for testing, move to AWS/DO for production scale.

---

## 🎯 Next Steps

1. **Choose a deployment platform** (Railway recommended for quick start)
2. **Setup environment variables**
3. **Deploy backend**
4. **Run database migrations**
5. **Test all endpoints**
6. **Deploy frontend** (update API URL)
7. **Setup custom domain** (optional)
8. **Configure monitoring**

---

## 📞 Support

- **Documentation:** `/docs` endpoint (FastAPI auto-docs)
- **Issues:** GitHub Issues
- **Health Check:** `GET /api/health`

**Deployment Status:** ✅ Production Ready
**Last Updated:** November 5, 2025
