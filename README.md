# 🏥 InsightCare Healthcare Application

Full-stack AI-powered disease diagnosis system with FastAPI backend and Next.js frontend.

---

## 🚀 Quick Start

### **Option 1: One-Click Start (Recommended)**

**Double-click:** `START-INSIGHTCARE.bat`

This will:
- Start the backend server (port 8000)
- Start the frontend server (port 3000)
- Open the app in your browser automatically

### **Option 2: Manual Start**

**1. Start Backend:**
```powershell
cd insightcare-backend
python -m uvicorn app.main:app --reload --host 127.0.0.1 --port 8000
```

**2. Start Frontend (new terminal):**
```powershell
cd insightcare-frontend
npm run dev
```

**3. Open Browser:**
- Frontend: http://localhost:3000
- Backend API Docs: http://127.0.0.1:8000/docs

---

## 📋 Why Servers Keep Stopping

**Common Reasons:**

1. **VS Code Terminal Issues:**
   - VS Code terminals can stop when switching tabs or closing VS Code
   - **Solution:** Use the `.bat` files which run in separate CMD windows

2. **Port Conflicts:**
   - Another app using port 3000 or 8000
   - **Check:** `netstat -ano | findstr ":3000 :8000"`
   - **Fix:** Kill the process or change ports

3. **Python/Node Not in PATH:**
   - Commands not found after terminal restart
   - **Fix:** Restart VS Code or use full paths in `.bat` files

4. **Ctrl+C Accidentally Pressed:**
   - Stops the server in terminal
   - **Solution:** Use persistent `.bat` files

5. **Computer Sleep/Hibernate:**
   - Servers stop when computer sleeps
   - **Fix:** Restart using `.bat` files

---

## ✅ Recommended Workflow

### **For Development:**

1. **Double-click** `START-INSIGHTCARE.bat` on your desktop
2. Two CMD windows will open (don't close them!)
3. Browser opens automatically to http://localhost:3000
4. Make code changes - servers auto-reload
5. When done, close the CMD windows

### **For Production:**

See deployment guides in:
- `insightcare-backend/README.md` - Backend deployment
- `insightcare-frontend/README.md` - Frontend deployment

---

## 🔧 Troubleshooting

### **Servers Won't Start:**

```powershell
# Check if ports are in use
netstat -ano | findstr ":3000 :8000"

# Kill processes on those ports
Get-Process -Id <PID> | Stop-Process -Force

# Restart servers
START-INSIGHTCARE.bat
```

### **Backend Database Error:**

```powershell
# Check PostgreSQL is running
Get-Service | Where-Object {$_.Name -like "*postgresql*"}

# If stopped, start it
Start-Service postgresql-x64-18
```

### **Frontend Can't Connect to Backend:**

1. Check backend is running: http://127.0.0.1:8000/docs
2. Check CORS settings in `insightcare-backend/app/main.py`
3. Verify `.env.local` has: `NEXT_PUBLIC_API_URL=http://127.0.0.1:8000/api`

---

## 📂 Project Structure

```
healthcare web app/
├── START-INSIGHTCARE.bat    ← Click this to start everything!
├── start-backend.bat         ← Start backend only
├── start-frontend.bat        ← Start frontend only
│
├── insightcare-backend/      ← FastAPI Backend
│   ├── app/
│   │   ├── api/             (auth, diagnosis, health endpoints)
│   │   ├── models/          (SQLAlchemy database models)
│   │   ├── schemas/         (Pydantic validation)
│   │   ├── services/        (business logic + AI)
│   │   └── utils/           (security, JWT, dependencies)
│   ├── .env                 (database config)
│   └── requirements.txt
│
└── insightcare-frontend/     ← Next.js Frontend
    ├── app/
    │   ├── login/           (login page)
    │   ├── register/        (registration)
    │   ├── dashboard/       (main diagnosis UI)
    │   └── history/         (diagnosis history)
    ├── contexts/            (auth state management)
    ├── lib/                 (API client, types)
    └── .env.local           (backend URL config)
```

---

## 🎯 Features

✅ **Authentication:** JWT-based login/register  
✅ **AI Diagnosis:** Symptom analysis with 5 disease patterns  
✅ **History:** Track all diagnoses  
✅ **Security:** bcrypt password hashing, input validation  
✅ **Database:** PostgreSQL with SQLAlchemy ORM  
✅ **Modern UI:** Next.js 14 + Tailwind CSS  

---

## 🌐 URLs

| Service | URL | Description |
|---------|-----|-------------|
| **Frontend** | http://localhost:3000 | Main application |
| **Backend API** | http://127.0.0.1:8000 | REST API |
| **API Docs** | http://127.0.0.1:8000/docs | Swagger UI |
| **ReDoc** | http://127.0.0.1:8000/redoc | Alternative docs |

---

## 📧 Support

**Having issues?**
1. Check both CMD windows for error messages
2. Verify PostgreSQL is running
3. Check the troubleshooting section above
4. Review logs in the terminal windows

---

## 📝 Password Requirements

- **Minimum:** 6 characters
- **Maximum:** 72 characters (bcrypt limit)
- **Must include:** Letters AND numbers
- Example: `Test123`, `MyPassword2024`

---

**Made with ❤️ by InsightCare Team**
