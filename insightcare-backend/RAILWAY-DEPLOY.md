# ⚡ ONE-CLICK Backend Deployment to Railway

## Your Situation
- ✅ Frontend deployed: https://insight-care-rust.vercel.app/
- ❌ Backend NOT deployed
- 🎯 Goal: Deploy backend in 5 minutes

---

## 🚀 CLICK THIS LINK TO DEPLOY

### Option 1: Railway (Recommended - Easiest)

**Click here to auto-deploy:**
```
https://railway.app/new/github
```

Then:
1. Select your GitHub repo: **`lavleshydv/lavleshfastapi`**
2. Select source: **`insightcare-backend`** folder
3. Railway will ask for environment variables → Fill them in (see below)
4. Click "Deploy" 
5. Done! You'll get a URL in 3-5 minutes

---

## 📝 Environment Variables to Add to Railway

Copy-paste these into Railway's "Variables" section:

```
DATABASE_URL=${{Postgres.DATABASE_URL}}
SECRET_KEY=UImfFjvEHCZ0i7N438ubPldGDWhywzkL
FRONTEND_URL=https://insight-care-rust.vercel.app
ENVIRONMENT=production
ALGORITHM=HS256
ACCESS_TOKEN_EXPIRE_MINUTES=1440
```

⚠️ **IMPORTANT:** Before entering these:
1. Add PostgreSQL database first in Railway
2. The `DATABASE_URL` will auto-fill when PostgreSQL is added

---

## 📋 Step-by-Step (If Above Link Doesn't Work)

### Step 1: Go to Railway
```
https://railway.app
```

### Step 2: Sign In with GitHub
- Click "Sign in with GitHub"
- Authorize Railway to access your GitHub repos

### Step 3: Create New Project
- Click **"New Project"**
- Select **"Deploy from GitHub repo"**
- Search for: **`lavleshydv/lavleshfastapi`**
- Select it

### Step 4: Configure Root Directory
- Railway Settings → Root Directory
- Set to: **`insightcare-backend`**

### Step 5: Add PostgreSQL Database
- In your Railway project, click **"+ New"**
- Select **"Database"** → **"PostgreSQL"**
- Wait for it to initialize

### Step 6: Set Environment Variables
- Go to Backend Service → **Variables** tab
- Add all variables from the list above

### Step 7: Deploy!
- Click **"Deploy"** button
- Wait 3-5 minutes for build and startup

---

## ✅ After Deployment Completes

### Get Your Backend URL

Railway will show you a URL like:
```
https://insightcare-backend-production-xxx.up.railway.app
```

**Copy this URL** - you need it for the next step!

### Test Backend is Working

Open this in your browser (replace with your actual URL):
```
https://insightcare-backend-production-xxx.up.railway.app/api/health
```

**Should show:**
```json
{
  "status": "healthy",
  "timestamp": "...",
  "version": "1.0.0",
  "database": "connected"
}
```

### Test ML Models Loaded

```
https://insightcare-backend-production-xxx.up.railway.app/api/ml/health
```

**Should show:**
```json
{
  "ml_available": true,
  "total_symptoms": 131,
  "total_diseases": 41,
  "models_loaded": [...]
}
```

---

## 🔗 Connect Frontend to Backend

### Step 1: Go to Vercel Dashboard
```
https://vercel.com/dashboard
```

### Step 2: Select Your Project
Click: **`insight-care-rust`**

### Step 3: Go to Settings
Settings → **Environment Variables**

### Step 4: Add New Variable
```
Name: NEXT_PUBLIC_API_URL
Value: https://your-railway-url.up.railway.app/api
```

⚠️ **IMPORTANT:** Replace `your-railway-url` with your actual Railway URL!

### Step 5: Apply to All
- Select: **Production, Preview, Development**
- Click **"Save"**

### Step 6: Redeploy Frontend
- Go to Deployments tab
- Click the 3-dot menu (⋯) on the latest deployment
- Click **"Redeploy"**
- Wait 2-3 minutes

---

## 🧪 Verify Everything Works

### Open Your Frontend
```
https://insight-care-rust.vercel.app/
```

**Check:**
- [ ] Warning "ML models unavailable" is GONE
- [ ] Can see "Powered by Hybrid Quantum-Classical AI"
- [ ] Can see all symptoms listed

### Try to Register
1. Click "Sign Up" 
2. Enter email and password
3. Should succeed (data saved to backend database)

### Try Symptom Analysis
1. Go to "Symptoms" page
2. Select some symptoms (fever, cough, etc.)
3. Click "Analyze"
4. Should get AI diagnosis results

---

## 🐛 Troubleshooting

### Issue: Railway deployment fails
**Check logs:** Railway → Deployments → View Logs
**Common causes:**
- Wrong root directory (should be `insightcare-backend`)
- Missing `requirements.txt` 
- Syntax error in code

### Issue: "ML models unavailable" still shows
**Fix:** 
1. Hard refresh browser: **Ctrl+Shift+R**
2. Wait 30 seconds
3. Refresh again

**If still showing:**
- Check Vercel env var `NEXT_PUBLIC_API_URL` is set correctly
- Redeploy Vercel again

### Issue: Can't register/login
**Check:**
- Backend health endpoint working: `https://your-url/api/health`
- Frontend has correct API URL in environment
- No CORS errors in browser console (F12)

### Issue: "Database connection failed"
**Fix:**
- PostgreSQL database added to Railway? 
- Check `DATABASE_URL` is set to `${{Postgres.DATABASE_URL}}`

---

## 💰 Cost
- **Free tier:** $5 credit/month (covers backend + database)
- **After free tier:** ~$3-5/month

---

## 🎯 Expected Result

When everything is deployed:

**Before:**
```
Frontend: ✅ Working but isolated
Backend: ❌ Not deployed
Message: "ML models unavailable"
Features: Can't register, can't analyze symptoms
```

**After:**
```
Frontend: ✅ https://insight-care-rust.vercel.app/
Backend: ✅ https://your-railway-url.up.railway.app/
Database: ✅ PostgreSQL on Railway
ML Models: ✅ Loaded and working
Features: ✅ Full app working end-to-end
```

---

## 🚀 TL;DR (Too Long; Didn't Read)

1. Go to: https://railway.app/new/github
2. Deploy `insightcare-backend` from your repo
3. Add PostgreSQL database
4. Set environment variables (copy from above)
5. Wait 5 minutes
6. Copy your Railway URL
7. Go to Vercel → Add `NEXT_PUBLIC_API_URL` env var
8. Redeploy Vercel
9. Done! ✅

---

## ❓ Questions?

If you get stuck:
- Share your Railway URL
- Share any error messages
- I'll help you fix it

**Let's get your app fully deployed! 🚀**
