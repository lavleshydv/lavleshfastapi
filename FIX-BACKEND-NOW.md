# 🚨 URGENT FIX: Deploy Backend for InsightCare

## Current Problem

❌ **Your frontend:** https://insight-care-rust.vercel.app/  
❌ **Error:** "ML models unavailable" (backend not connected)  
❌ **Your frontend is trying to call:** `http://localhost:8000/api` (doesn't exist)

---

## ✅ Solution: 10-Minute Backend Deployment

### Step 1: Deploy to Railway (5 minutes)

1. **Open Railway:** https://railway.app
2. **Sign in with GitHub** (same account with your repo)
3. **Click "New Project"**
4. **Select "Deploy from GitHub repo"**
5. **Choose your repository:** `lavleshydv/lavleshfastapi`
6. **Important:** Select the `insightcare-backend` folder as the root

### Step 2: Add PostgreSQL Database (1 minute)

In your Railway project:

1. **Click "+ New"** button
2. **Select "Database"**
3. **Choose "PostgreSQL"**
4. Railway will automatically create the database and link it

### Step 3: Set Environment Variables (2 minutes)

In Railway → Your Backend Service → Variables tab, add these:

```bash
# Database (Railway auto-fills this when you add PostgreSQL)
DATABASE_URL=${{Postgres.DATABASE_URL}}

# Generate SECRET_KEY - Run this in PowerShell and copy the result:
# -join ((48..57) + (65..90) + (97..122) | Get-Random -Count 32 | ForEach-Object {[char]$_})
SECRET_KEY=paste-your-generated-secret-here

# Your Vercel frontend URL (EXACT URL, no trailing slash)
FRONTEND_URL=https://insight-care-rust.vercel.app

# Environment settings
ENVIRONMENT=production
ALGORITHM=HS256
ACCESS_TOKEN_EXPIRE_MINUTES=1440
```

### Step 4: Configure Deployment Settings

Railway → Settings → Deploy:

**Start Command:**

```bash
alembic upgrade head && uvicorn app.main:app --host 0.0.0.0 --port $PORT
```

**Watch Paths:** (if needed)

```
insightcare-backend/**
```

### Step 5: Deploy!

Click **"Deploy"** - Railway will:

- Install Python dependencies
- Run database migrations
- Load ML models (Random Forest + XGBoost)
- Start FastAPI server

You'll get a URL like: `https://insightcare-backend-production.up.railway.app`

---

## Step 6: Update Vercel (2 minutes)

1. **Go to Vercel Dashboard:** https://vercel.com/dashboard
2. **Select your project:** `insight-care-rust`
3. **Settings → Environment Variables**
4. **Add new variable:**
   ```
   Name: NEXT_PUBLIC_API_URL
   Value: https://your-railway-backend-url.up.railway.app/api
   ```
   ⚠️ **Important:** Add `/api` at the end!
5. **Apply to:** Production, Preview, Development
6. **Click "Save"**
7. **Redeploy:** Go to Deployments → Latest → ⋯ → Redeploy

---

## ✅ Verify It's Working

### Test 1: Backend Health

Open in browser or run:

```powershell
Invoke-RestMethod -Uri "https://your-railway-url.up.railway.app/api/health"
```

**Expected:**

```json
{
  "status": "healthy",
  "timestamp": "2026-01-28T...",
  "version": "1.0.0",
  "database": "connected"
}
```

### Test 2: ML Models Loaded

```powershell
Invoke-RestMethod -Uri "https://your-railway-url.up.railway.app/api/ml/health"
```

**Expected:**

```json
{
  "ml_available": true,
  "total_symptoms": 131,
  "total_diseases": 41,
  "models_loaded": ["Random Forest (100 trees)", "XGBoost (100 estimators)"]
}
```

### Test 3: Frontend Fixed

1. Go to: https://insight-care-rust.vercel.app/
2. The warning "ML models unavailable" should be **GONE**
3. Click "Symptoms" or "Dashboard"
4. Try to register/login
5. Submit symptoms and get AI diagnosis

---

## 🐛 Troubleshooting

### Issue: Railway build fails

**Check:** Make sure Railway is deploying from `insightcare-backend` folder, not root

**Fix:**

- Railway Settings → Root Directory → Set to `insightcare-backend`
- Or move `insightcare-backend` contents to repo root

### Issue: Database error

**Check:** PostgreSQL added to project?

**Fix:**

- Railway → Add Database → PostgreSQL
- Make sure `DATABASE_URL` is set to `${{Postgres.DATABASE_URL}}`

### Issue: ML models not loading

**Check:** Are model files in your Git repo?

```powershell
# Run from your workspace:
cd "C:\Users\WINDOWS 11\OneDrive\Desktop\healthcare web app\insightcare-backend"
git ls-files app/ml_module/models/
```

**Should show:**

```
app/ml_module/models/label_encoder.pkl
app/ml_module/models/random_forest_model.pkl
app/ml_module/models/xgboost_model.pkl
```

**If empty, add them:**

```powershell
git add app/ml_module/models/*.pkl
git commit -m "Add ML model files for deployment"
git push
```

### Issue: CORS error on frontend

**Symptom:** Browser console shows "blocked by CORS policy"

**Fix:** Make sure in Railway backend environment variables:

```bash
FRONTEND_URL=https://insight-care-rust.vercel.app
```

**NO trailing slash!** Must match exactly.

### Issue: Vercel still shows "ML models unavailable"

**Check:** Did you redeploy after adding env var?

**Fix:**

1. Vercel → Deployments → Latest deployment → ⋯ menu
2. Click "Redeploy"
3. Wait 1-2 minutes for rebuild
4. Hard refresh frontend (Ctrl+Shift+R)

---

## 📊 Expected Results After Fix

**Before (Current):**

```
Frontend: ✅ Working (but isolated)
Backend: ❌ Not deployed
Database: ❌ None
ML Models: ❌ Unavailable
Auth: ❌ Can't login
Diagnosis: ❌ Can't analyze symptoms
```

**After (Fixed):**

```
Frontend: ✅ https://insight-care-rust.vercel.app/
Backend: ✅ https://your-app.up.railway.app/
Database: ✅ PostgreSQL on Railway
ML Models: ✅ Random Forest + XGBoost loaded
Auth: ✅ Register/Login working
Diagnosis: ✅ AI symptom analysis working
```

---

## 💰 Cost

**Railway:**

- First $5 free each month
- Backend + PostgreSQL = ~$3-5/month after free credit
- Can pause/delete anytime

**Total:** Free to start, ~$3-5/month after free tier

---

## 🚀 Quick Commands Reference

### Generate SECRET_KEY (PowerShell):

```powershell
-join ((48..57) + (65..90) + (97..122) | Get-Random -Count 32 | ForEach-Object {[char]$_})
```

### Check if models are in Git:

```powershell
cd "C:\Users\WINDOWS 11\OneDrive\Desktop\healthcare web app\insightcare-backend"
git ls-files app/ml_module/models/
```

### Test backend health (after deploy):

```powershell
Invoke-RestMethod -Uri "https://your-railway-url/api/health"
```

### Test ML models (after deploy):

```powershell
Invoke-RestMethod -Uri "https://your-railway-url/api/ml/health"
```

---

## ⏱️ Timeline

- **Railway setup:** 5 minutes
- **Environment variables:** 2 minutes
- **First deployment:** 3-5 minutes (Railway builds automatically)
- **Vercel update:** 2 minutes
- **Total:** ~12-15 minutes

---

## ✅ Checklist

### Backend Deployment

- [ ] Railway account created
- [ ] New project from GitHub
- [ ] PostgreSQL database added
- [ ] Environment variables set (DATABASE_URL, SECRET_KEY, FRONTEND_URL, etc.)
- [ ] Deployment successful
- [ ] Backend URL obtained (e.g., `https://xxx.up.railway.app`)
- [ ] `/api/health` returns "healthy"
- [ ] `/api/ml/health` shows models loaded

### Frontend Update

- [ ] Vercel environment variable added: `NEXT_PUBLIC_API_URL`
- [ ] Value set to: `https://your-railway-url.up.railway.app/api`
- [ ] Vercel redeployed
- [ ] Hard refresh browser (Ctrl+Shift+R)
- [ ] Warning "ML models unavailable" is GONE
- [ ] Can register new user
- [ ] Can login
- [ ] Can submit symptoms and get diagnosis

---

## 🆘 If You Get Stuck

**Share with me:**

1. Your Railway backend URL (e.g., `https://xxx.up.railway.app`)
2. Screenshot of Railway logs (if deployment fails)
3. Screenshot of browser console (F12) if frontend still has issues
4. Any error messages you see

I'll help you fix it immediately!

---

## 🎯 DO THIS NOW:

1. Open https://railway.app
2. Deploy backend (follow steps above)
3. Copy your Railway backend URL
4. Tell me the URL so I can verify it's working
5. Then I'll help you update Vercel

**Let's get your app fully working! 🚀**
