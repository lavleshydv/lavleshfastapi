# Google OAuth Setup Guide

## How to Enable Google Sign-In

### 1. Create Google Cloud Project

1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Click "Select a project" → "New Project"
3. Enter project name: "InsightCare" → Click "Create"

### 2. Enable Google+ API

1. In your project, go to "APIs & Services" → "Library"
2. Search for "Google+ API" or "Google Identity Services"
3. Click "Enable"

### 3. Create OAuth Credentials

1. Go to "APIs & Services" → "Credentials"
2. Click "Create Credentials" → "OAuth client ID"
3. Configure consent screen (if prompted):
   - User Type: External → Click "Create"
   - App name: InsightCare
   - User support email: your email
   - Developer contact: your email
   - Click "Save and Continue" through all steps
4. Create OAuth client ID:
   - Application type: **Web application**
   - Name: "InsightCare Web Client"
   - **Authorized JavaScript origins:**
     - `http://localhost:3000`
     - `http://127.0.0.1:3000`
   - **Authorized redirect URIs:**
     - `http://localhost:3000`
     - `http://127.0.0.1:3000`
   - Click "Create"

### 4. Get Your Client ID

1. After creation, you'll see a popup with:
   - **Client ID** (looks like: `123456789-abc.apps.googleusercontent.com`)
   - Client Secret (not needed for frontend)
2. Copy the **Client ID**

### 5. Configure Your Application

#### Frontend (.env.local):
```bash
NEXT_PUBLIC_GOOGLE_CLIENT_ID=your-actual-client-id-here.apps.googleusercontent.com
```

#### Backend (.env):
```bash
GOOGLE_CLIENT_ID=your-actual-client-id-here.apps.googleusercontent.com
```

### 6. Update Backend Environment

Add to `insightcare-backend/.env`:
```bash
GOOGLE_CLIENT_ID=your-actual-client-id-here.apps.googleusercontent.com
```

### 7. Restart Servers

```powershell
# Restart backend
cd insightcare-backend
python -m uvicorn app.main:app --reload --host 127.0.0.1 --port 8000

# Restart frontend (in new terminal)
cd Insightcare
npm run dev
```

## Testing Google Sign-In

1. Go to http://localhost:3000/login
2. Click the Google Sign-In button
3. Choose your Google account
4. Grant permissions
5. You should be redirected to the dashboard!

## Important Notes

- **For Production**: Use your actual domain in Authorized origins/redirects
- **Security**: Keep Client Secret private (only used on backend)
- **Testing**: You can add test users in Google Cloud Console → OAuth consent screen → Test users
- **Verification**: Unverified apps show a warning - add test users or submit for verification

## Troubleshooting

### "Error 400: redirect_uri_mismatch"
- Check that `http://localhost:3000` is in Authorized redirect URIs
- Make sure there are no trailing slashes

### "idpiframe_initialization_failed"
- Check that JavaScript origins are correct
- Ensure cookies are enabled

### "Google Client ID not configured"
- Verify `NEXT_PUBLIC_GOOGLE_CLIENT_ID` is set in `.env.local`
- Restart the frontend server after updating .env

## Backend API Endpoint

The backend now has a Google OAuth endpoint:

```
POST /api/auth/google
Content-Type: application/json

{
  "token": "google-id-token-from-frontend"
}

Response:
{
  "access_token": "jwt-token",
  "token_type": "Bearer",
  "user": {
    "id": "uuid",
    "email": "user@example.com",
    "name": "User Name",
    "username": "user_name_12345678"
  },
  "is_new_user": true
}
```

The backend will:
1. Verify the Google token
2. Create a new user if doesn't exist
3. Return JWT token for authentication
4. Auto-verify email (since Google verified it)
