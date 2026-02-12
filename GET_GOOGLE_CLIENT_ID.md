# Google OAuth Setup - Step by Step

## 1. Open Google Cloud Console
🔗 https://console.cloud.google.com/

## 2. Create New Project
- Click dropdown at top (says "Select a project")
- Click "NEW PROJECT"
- Project name: `InsightCare-Healthcare`
- Click "CREATE"
- Wait for project to be created (15 seconds)

## 3. Configure OAuth Consent Screen
- Left menu → "APIs & Services" → "OAuth consent screen"
- User Type: Select "External"
- Click "CREATE"

**App Information:**
- App name: `InsightCare Healthcare`
- User support email: (select your email from dropdown)
- App logo: (skip for now)

**App domain (optional - skip these):**
- Leave blank

**Developer contact information:**
- Email addresses: (your email)

Click "SAVE AND CONTINUE"

**Scopes (Step 2):**
- Just click "SAVE AND CONTINUE" (don't add any)

**Test users (Step 3):**
- Click "ADD USERS"
- Enter your email address
- Click "ADD"
- Click "SAVE AND CONTINUE"

**Summary (Step 4):**
- Click "BACK TO DASHBOARD"

## 4. Create OAuth Client ID
- Left menu → "APIs & Services" → "Credentials"
- Click "CREATE CREDENTIALS" (button at top)
- Select "OAuth client ID"

**Create OAuth client ID:**
- Application type: `Web application`
- Name: `InsightCare Web Client`

**Authorized JavaScript origins:**
- Click "ADD URI"
- Enter: `http://localhost:3000`
- Click "ADD URI" again
- Enter: `http://127.0.0.1:3000`

**Authorized redirect URIs:**
- Click "ADD URI"
- Enter: `http://localhost:3000`
- Click "ADD URI" again  
- Enter: `http://127.0.0.1:3000`

Click "CREATE"

## 5. Copy Your Credentials
A popup will appear showing:
```
Your Client ID
123456789-abcdefghijk.apps.googleusercontent.com

Your Client Secret
GOCSPX-xxxxxxxxxxxxxxxxx
```

**COPY THE CLIENT ID** (the long string ending in .apps.googleusercontent.com)

## 6. Paste Below
Once you have the Client ID, paste it here and I'll configure your app.

---

## Need Help?
- Can't find the menu? Look for the "hamburger" icon (≡) at top left
- Project not showing? Make sure it's selected in the dropdown at the very top
- Getting errors? Make sure you're logged into Google Cloud Console

## Already Have a Client ID?
If you've done this before, you can find your existing credentials:
- Go to: https://console.cloud.google.com/apis/credentials
- Find "InsightCare Web Client" in the OAuth 2.0 Client IDs list
- Click on it to see your Client ID
