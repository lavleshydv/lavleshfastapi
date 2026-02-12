## 🔑 Google OAuth Setup - Quick Start

### Current Status
❌ Google Sign-In is **NOT configured** - you need to add your Google Client ID

### Step-by-Step Setup (5 minutes)

#### 1. Go to Google Cloud Console
🔗 **https://console.cloud.google.com/**

#### 2. Create/Select Project
- Click dropdown at top → "New Project"
- Name: `InsightCare` → Click "Create"

#### 3. Configure OAuth Consent Screen
- Menu → "APIs & Services" → "OAuth consent screen"
- User Type: **External** → "Create"
- Fill required fields:
  - App name: `InsightCare`
  - User support email: (your email)
  - Developer contact: (your email)
- Click "Save and Continue" through all steps

#### 4. Create Credentials
- Menu → "APIs & Services" → "Credentials"
- Click "+ CREATE CREDENTIALS" → "OAuth client ID"
- Settings:
  ```
  Application type: Web application
  Name: InsightCare Web Client
  
  Authorized JavaScript origins:
  - http://localhost:3000
  - http://127.0.0.1:3000
  
  Authorized redirect URIs:
  - http://localhost:3000
  - http://127.0.0.1:3000
  ```
- Click "Create"

#### 5. Copy Your Client ID
You'll see a popup with:
```
Client ID: 123456789-abc123def456.apps.googleusercontent.com
```
**Copy this entire string!**

#### 6. Update Configuration Files

**Frontend** (`Insightcare\.env.local`):
```bash
NEXT_PUBLIC_GOOGLE_CLIENT_ID=123456789-abc123def456.apps.googleusercontent.com
```

**Backend** (`insightcare-backend\.env`):
```bash
GOOGLE_CLIENT_ID=123456789-abc123def456.apps.googleusercontent.com
```

⚠️ **Important**: Use the SAME Client ID in both files!

#### 7. Restart Both Servers

**Backend:**
```powershell
cd "C:\Users\WINDOWS 11\OneDrive\Desktop\healthcare web app\insightcare-backend"
python -m uvicorn app.main:app --reload --host 127.0.0.1 --port 8000
```

**Frontend:**
```powershell
cd "C:\Users\WINDOWS 11\OneDrive\Desktop\healthcare web app\Insightcare"
npm run dev
```

#### 8. Test It! 🎉
1. Go to http://localhost:3000/login or http://localhost:3000/signup
2. Click the Google button
3. Sign in with your Google account
4. You should be redirected to the dashboard!

---

### Quick Troubleshooting

**"Error 400: redirect_uri_mismatch"**
- Make sure `http://localhost:3000` is in Authorized redirect URIs
- No trailing slash!

**"Google Sign-In is not configured" still showing**
- Check that Client ID is correct in `.env.local`
- Restart the frontend server (`npm run dev`)
- Make sure it doesn't say `YOUR_GOOGLE_CLIENT_ID_HERE`

**"idpiframe_initialization_failed"**
- Add `http://localhost:3000` to Authorized JavaScript origins
- Clear browser cache/cookies

**"Invalid token" from backend**
- Make sure GOOGLE_CLIENT_ID is set in backend `.env`
- Restart backend server
- Client IDs must match in frontend and backend

---

### For Testing (Without Publishing)

If you see "App not verified" warning:
1. Go to OAuth consent screen
2. Add yourself as a "Test user"
3. Click "Add Users" → enter your email
4. Now you can sign in without publishing the app

---

### Files to Update

✅ `Insightcare\.env.local` - Line 7: Replace `YOUR_GOOGLE_CLIENT_ID_HERE`
✅ `insightcare-backend\.env` - Line 31: Replace `YOUR_GOOGLE_CLIENT_ID_HERE`

After updating both files, **restart both servers**!

---

### Need Help?

- Full guide: See `GOOGLE_OAUTH_SETUP.md` in project root
- Google OAuth Docs: https://developers.google.com/identity/protocols/oauth2
- Create credentials: https://console.cloud.google.com/apis/credentials
