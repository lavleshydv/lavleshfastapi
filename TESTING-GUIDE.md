# 🧪 InsightCare Testing Guide

## Quick Start
Your app is starting! It will open automatically at http://localhost:3000

## URLs to Know
- **Frontend**: http://localhost:3000
- **Backend API**: http://127.0.0.1:8000
- **API Documentation**: http://127.0.0.1:8000/docs
- **Alternative API Docs**: http://127.0.0.1:8000/redoc

---

## 🧪 Testing Checklist

### 1. User Registration & Email Features ✅

**Test New User Registration:**
1. Go to http://localhost:3000
2. Click "Sign up" (or go to `/register`)
3. Fill in:
   - Name: Test User
   - Email: your-email@example.com
   - Password: Test123!
4. Click "Sign Up"
5. ✅ Should show success message about email verification
6. ✅ Check that registration is logged (Backend logs)

**Test Email Verification:**
1. Check backend logs for verification token
2. Go to: `http://localhost:3000/verify-email/[TOKEN]`
3. ✅ Should show success animation
4. ✅ Should redirect to login after 3 seconds

**Test Login with Unverified Email:**
1. Try to login before verifying
2. ✅ Should show error about verification
3. ✅ Should show "Resend Verification Email" button
4. Click resend button
5. ✅ Should show success message

**Test Forgot Password Flow:**
1. Go to http://localhost:3000/login
2. Click "Forgot password?" link
3. Enter email address
4. Click "Send Reset Link"
5. ✅ Should show success message
6. Check backend logs for reset token
7. Go to: `http://localhost:3000/reset-password/[TOKEN]`
8. Enter new password (min 8 chars, must have number)
9. Confirm password
10. Click "Reset Password"
11. ✅ Should show success and redirect to login

### 2. Authentication Tests ✅

**Test Login:**
1. Go to http://localhost:3000/login
2. Enter verified email and password
3. Click "Sign In"
4. ✅ Should redirect to dashboard
5. ✅ Login should be logged in audit logs

**Test Invalid Login:**
1. Try logging in with wrong password
2. ✅ Should show error message
3. ✅ Failed attempt should be logged

### 3. Diagnosis Features ✅

**Test Symptom Analysis (NEW - with required days):**
1. Login to the app
2. Go to Dashboard → "Analyze Symptoms" or `/diagnosis`
3. Add symptoms:
   - Symptom 1: fever
   - Symptom 2: cough
   - Symptom 3: sore throat
   - Click "+ Add Symptom" to test multiple symptoms
4. Select severity: Moderate
5. **Enter days**: 3 (REQUIRED FIELD - newly added!)
6. Click "Analyze Symptoms"
7. ✅ Should show diagnosis predictions
8. ✅ Should show confidence scores
9. ✅ Should show disclaimer

**Test Missing Days Validation:**
1. Fill symptoms and severity
2. Leave "days" field empty
3. Click "Analyze Symptoms"
4. ✅ Should show error: "Please enter how many days you have had these symptoms"

**Test Invalid Days:**
1. Enter 0 or negative number in days field
2. ✅ Should not allow (HTML5 validation: min="1")

### 4. Diagnosis History ✅

**Test History View:**
1. After making diagnosis requests
2. Click "History" in header
3. ✅ Should show list of past diagnoses
4. ✅ Should show pagination info (total, page, limit)
5. ✅ Should show timestamps

**Test Pagination:**
1. If you have 5+ diagnoses, check pagination
2. ✅ Should show page numbers
3. ✅ Should limit results per page

### 5. Security Features ✅

**Test Security Headers (Use Browser DevTools):**
1. Open browser DevTools (F12)
2. Go to Network tab
3. Make any request (login, diagnosis, etc.)
4. Click on response
5. Check "Headers" section
6. ✅ Should see these headers:
   - `X-Content-Type-Options: nosniff`
   - `X-Frame-Options: DENY`
   - `X-XSS-Protection: 1; mode=block`
   - `Strict-Transport-Security: max-age=31536000; includeSubDomains`
   - `Content-Security-Policy: ...`
   - `Referrer-Policy: strict-origin-when-cross-origin`
   - `Permissions-Policy: ...`

**Test Audit Logging:**
1. Check backend console logs
2. After login, should see:
   ```
   [info] audit_event event_type=login event_category=authentication status=success
   ```
3. After failed login:
   ```
   [info] audit_event event_type=login_failed event_category=authentication status=failure
   ```
4. After registration, password reset, etc.

**Test Rate Limiting:**
1. Make many requests quickly (e.g., spam login button)
2. ✅ Should eventually get rate limit error (429 or 403)
3. Wait a minute, try again
4. ✅ Should work again

### 6. API Documentation Tests ✅

**Test Swagger UI:**
1. Go to http://127.0.0.1:8000/docs
2. ✅ Should show interactive API documentation
3. Try "Try it out" on any endpoint
4. ✅ Should work

**Test ReDoc:**
1. Go to http://127.0.0.1:8000/redoc
2. ✅ Should show alternative API docs

### 7. Error Handling ✅

**Test 404 Pages:**
1. Go to http://localhost:3000/nonexistent-page
2. ✅ Should show error or redirect

**Test Invalid Token:**
1. Go to http://localhost:3000/reset-password/invalid-token
2. ✅ Should show "Invalid or Expired Link" error
3. ✅ Should offer to request new link

**Test Unauthorized Access:**
1. Logout or use incognito mode
2. Try to access http://localhost:3000/dashboard
3. ✅ Should redirect to login page

---

## 🐛 Common Issues & Solutions

### Backend Won't Start
```bash
# Check if port 8000 is already in use
netstat -ano | findstr :8000

# If something is using it, kill the process or change port
```

### Frontend Won't Start
```bash
# Install dependencies if needed
cd "C:\Users\WINDOWS 11\OneDrive\Desktop\healthcare web app\insightcare-frontend"
npm install

# Clear cache and restart
npm run dev
```

### Database Issues
```bash
# Apply migrations
cd "C:\Users\WINDOWS 11\OneDrive\Desktop\healthcare web app\insightcare-backend"
python -m alembic upgrade head

# Check migration status
python -m alembic current
```

### Email Not Sending
- Email features use mock/console output in development
- Check backend console logs for email content
- For production, configure SMTP settings in `.env`

---

## 📊 Test Data Suggestions

**Test Users:**
- Email: test1@example.com | Password: Test123!
- Email: test2@example.com | Password: Test456!

**Test Symptoms:**
- Cold: fever, cough, sore throat, runny nose
- Flu: fever, body aches, fatigue, headache
- Allergy: sneezing, itchy eyes, runny nose
- COVID-19: fever, cough, loss of taste, shortness of breath

**Test Days:**
- Acute: 1-3 days
- Moderate: 4-7 days
- Chronic: 14+ days

---

## ✅ Success Criteria

Your app is working correctly if:
- ✅ You can register a new account
- ✅ You can login/logout
- ✅ Email verification flow works
- ✅ Password reset flow works
- ✅ Symptom analysis requires and uses "days" input
- ✅ Diagnosis returns predictions
- ✅ History shows past diagnoses with pagination
- ✅ Security headers appear in responses
- ✅ Audit logs appear in backend console
- ✅ No console errors in browser
- ✅ All 19 unit tests pass

---

## 🎯 Next Steps After Testing

Once testing is complete:
1. Fix any bugs you find
2. Configure production settings (.env files)
3. Set up real PostgreSQL database
4. Configure real SMTP for emails
5. Deploy using Docker: `docker-compose up -d`

Happy Testing! 🚀
