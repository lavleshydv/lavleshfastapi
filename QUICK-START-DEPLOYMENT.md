# 🚀 Quick Backend Deployment for InsightCare

## Current Situation

✅ **Frontend:** Already deployed  
❌ **Backend:** Not deployed (frontend trying to connect to localhost:8000)

## Problem

Your frontend code has:

```typescript
baseURL: process.env.NEXT_PUBLIC_API_URL || "http://localhost:8000/api";
```

Since `NEXT_PUBLIC_API_URL` is not set in your deployed frontend, it's trying to connect to `localhost:8000` which doesn't exist in production.

---

## 🎯 Fastest Solution: Deploy Backend to Railway

### Step 1: Deploy Backend (5 minutes)

1. **Go to Railway:** https://railway.app
2. **Sign in with GitHub**
3. **New Project → Deploy from GitHub repo**
4. **Select:** `insightcare-backend` folder
5. **Add PostgreSQL database:**
   - Click **"+ New"**
   - Select **"Database → PostgreSQL"**
   - Railway will auto-create and link it

### Step 2: Configure Environment Variables

In Railway project settings, add these variables:

```bash
# Auto-filled by Railway when you add PostgreSQL
DATABASE_URL=${{Postgres.DATABASE_URL}}

# Generate a random secret (run in PowerShell):
# -join ((65..90) + (97..122) + (48..57) | Get-Random -Count 32 | ForEach-Object {[char]$_})
SECRET_KEY=your-generated-32-char-random-string

# Your deployed frontend URL (update this!)
FRONTEND_URL=https://your-frontend-app.vercel.app

# Environment
ENVIRONMENT=production
ALGORITHM=HS256
ACCESS_TOKEN_EXPIRE_MINUTES=1440
```

### Step 3: Configure Start Command

Railway Settings → Deploy:

```bash
alembic upgrade head && uvicorn app.main:app --host 0.0.0.0 --port $PORT
```

### Step 4: Deploy!

Railway will automatically:

- Install Python dependencies from `requirements.txt`
- Run migrations (`alembic upgrade head`)
- Start your FastAPI server
- Give you a URL like: `https://insightcare-backend-production.up.railway.app`

---

## 🔄 Update Your Frontend

After backend is deployed, you need to tell your frontend where the API is:

### Option A: If using Vercel/Netlify

1. Go to your frontend deployment settings
2. Add environment variable:
   ```
   NEXT_PUBLIC_API_URL=https://your-backend.up.railway.app/api
   ```
3. Redeploy frontend (most platforms auto-redeploy when env vars change)

### Option B: If using GitHub Pages or static hosting

You need to rebuild with the environment variable:

```powershell
# In your frontend directory
cd "C:\Users\WINDOWS 11\OneDrive\Desktop\healthcare web app"

# Create .env.local file
@"
NEXT_PUBLIC_API_URL=https://your-backend.up.railway.app/api
"@ | Out-File -FilePath .env.local -Encoding utf8

# Rebuild
npm run build

# Redeploy the new build
```

---

## 🧪 Test Your Deployment

### 1. Test Backend Health

```powershell
# Replace with your Railway URL
Invoke-RestMethod -Uri "https://your-backend.up.railway.app/api/health"
```

**Expected response:**

```json
{
  "status": "healthy",
  "timestamp": "2026-01-28T...",
  "version": "1.0.0",
  "database": "connected"
}
```

### 2. Test ML Models

```powershell
Invoke-RestMethod -Uri "https://your-backend.up.railway.app/api/ml/health"
```

**Expected response:**

```json
{
  "ml_available": true,
  "total_symptoms": 131,
  "total_diseases": 41,
  "models_loaded": ["Random Forest (100 trees)", "XGBoost (100 estimators)"]
}
```

### 3. Test from Browser

Open your deployed frontend and:

1. Try to sign up / log in
2. Go to Symptom Analysis page
3. Submit symptoms
4. Check browser DevTools → Network tab for API calls

---

## 📋 Complete Checklist

### Backend Deployment

- [ ] Railway project created
- [ ] PostgreSQL database added
- [ ] Environment variables configured:
  - [ ] `DATABASE_URL` (auto-filled)
  - [ ] `SECRET_KEY` (generate random)
  - [ ] `FRONTEND_URL` (your frontend URL)
  - [ ] `ENVIRONMENT=production`
- [ ] Deploy successful
- [ ] Health endpoint working: `/api/health`
- [ ] ML models loaded: `/api/ml/health`

### Frontend Update

- [ ] `NEXT_PUBLIC_API_URL` environment variable set
- [ ] Frontend redeployed with new env var
- [ ] Can register/login from deployed frontend
- [ ] Can submit symptoms and get diagnosis
- [ ] Browser console shows no CORS errors

---

## 🐛 Common Issues & Fixes

### Issue 1: CORS Error

**Symptom:** Browser console shows "Access-Control-Allow-Origin" error

**Fix:** Make sure `FRONTEND_URL` in backend env vars matches your frontend domain exactly:

```bash
# ✅ Correct
FRONTEND_URL=https://insightcare.vercel.app

# ❌ Wrong (trailing slash)
FRONTEND_URL=https://insightcare.vercel.app/

# ❌ Wrong (http instead of https)
FRONTEND_URL=http://insightcare.vercel.app
```

### Issue 2: Database Connection Failed

**Symptom:** Backend health check shows `"database": "error"`

**Fix:**

1. Make sure PostgreSQL is added to Railway project
2. Check `DATABASE_URL` is set correctly: `postgresql://user:pass@host:5432/dbname`
3. Run migrations: Railway → Settings → Deploy → Add to start command: `alembic upgrade head && ...`

### Issue 3: ML Models Not Loading

**Symptom:** `/api/ml/health` returns `"ml_available": false`

**Fix:** Make sure the `app/ml_module/models/` directory is included in your Git repo:

```powershell
# Check if models are committed
git ls-files insightcare-backend/app/ml_module/models/

# If empty, add them:
cd "C:\Users\WINDOWS 11\OneDrive\Desktop\healthcare web app\insightcare-backend"
git add app/ml_module/models/*.pkl
git commit -m "Add ML model files"
git push
```

### Issue 4: Frontend Still Using localhost

**Symptom:** API calls go to `localhost:8000`

**Fix:** Environment variables in Next.js MUST start with `NEXT_PUBLIC_` to be available in browser:

```bash
# ✅ Correct
NEXT_PUBLIC_API_URL=https://backend.railway.app/api

# ❌ Wrong (missing NEXT_PUBLIC_)
API_URL=https://backend.railway.app/api
```

---

## 🎯 Alternative Platforms

If Railway doesn't work for you, try these:

### Render.com

- Free tier available
- Similar to Railway
- Guide: See DEPLOYMENT.md → Option 3

### Heroku

```bash
# Install Heroku CLI
# https://devcenter.heroku.com/articles/heroku-cli

# Login
heroku login

# Create app
cd insightcare-backend
heroku create insightcare-backend

# Add PostgreSQL
heroku addons:create heroku-postgresql:mini

# Set env vars
heroku config:set SECRET_KEY=your-secret
heroku config:set FRONTEND_URL=https://your-frontend.app
heroku config:set ENVIRONMENT=production

# Deploy
git push heroku main

# Run migrations
heroku run alembic upgrade head
```

### DigitalOcean App Platform

- $5/month for basic plan
- Includes database
- Guide: See DEPLOYMENT.md → Option 5

---

## 💡 Pro Tips

1. **Always set a strong SECRET_KEY in production:**

   ```powershell
   # Generate in PowerShell:
   -join ((65..90) + (97..122) + (48..57) | Get-Random -Count 32 | ForEach-Object {[char]$_})
   ```

2. **Use Railway's auto-deploy feature:**
   - Every `git push` to your main branch will auto-deploy
   - Great for continuous deployment

3. **Monitor your backend:**
   - Railway Dashboard → Logs (live)
   - Set up health check monitoring (Railway has built-in)

4. **Database backups:**
   - Railway Pro plan includes automatic backups
   - Or manually backup: Railway → Database → Download

---

## 📊 Expected Costs

| Platform    | Free Tier    | Hobby Plan | Pro Plan  |
| ----------- | ------------ | ---------- | --------- |
| **Railway** | $5 credit/mo | $5/month   | $20/month |
| **Render**  | 750 hrs/mo   | $7/month   | $25/month |
| **Heroku**  | None         | $7/month   | $25/month |

**Recommendation:** Railway offers best balance of ease + features for your stack.

---

## ✅ Success Criteria

Your deployment is complete when:

1. ✅ Backend health endpoint returns `"status": "healthy"`
2. ✅ ML health endpoint shows models loaded
3. ✅ You can register/login from deployed frontend
4. ✅ You can submit symptoms and get diagnosis results
5. ✅ No CORS errors in browser console
6. ✅ Database persists data between restarts

---

## 🆘 Need Help?

If you encounter issues:

1. **Check Railway logs:** Project → Deployments → View Logs
2. **Check browser console:** F12 → Console tab
3. **Check Network tab:** F12 → Network → Look for failed requests
4. **Test backend directly:** Use the health check endpoints
5. **Share error messages:** Copy exact error from logs/console

---

**Next Step:** Go to https://railway.app and start deploying! It should take about 5-10 minutes total.

**After deployment, update me with:**

- Your Railway backend URL
- Your frontend hosting platform (Vercel/Netlify/etc)
- Any errors you encounter

I'll help you configure everything correctly! 🚀
