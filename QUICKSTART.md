# Quick Start Guide

Get IndigoSystems.health up and running in minutes!

## Prerequisites

Install these before starting:
- **Node.js 18+**: https://nodejs.org/
- **Flutter 3.0+**: https://flutter.dev/docs/get-started/install

## Installation

```bash
# Clone the repository
git clone https://github.com/Neo190877/indigosystems.health.git
cd indigosystems.health

# Install backend dependencies
cd backend
npm install
cd ..

# Install dashboard dependencies
cd dashboard
flutter pub get
cd ..
```

## Running in Development Mode

### Option 1: Quick Start (Mock Data)

You can run the system without Firebase for development:

**Terminal 1 - Backend:**
```bash
cd backend
# Create a minimal .env (Firebase not required for mock mode)
echo "PORT=3000" > .env
echo "NODE_ENV=development" >> .env
echo "ALLOWED_ORIGINS=http://localhost:5000" >> .env

# Start backend
npm run dev
```

Backend will start on http://localhost:3000 (in degraded mode without Firebase)

**Terminal 2 - Dashboard:**
```bash
cd dashboard
flutter run -d chrome --web-port=5000
```

Dashboard will open in Chrome at http://localhost:5000

### Demo Accounts

Use these credentials to login (mock authentication):

**Architect (Primary User):**
- Email: `architect@indigo.local`
- Password: `anything`

**Partner (Caregiver):**
- Email: `partner@indigo.local`  
- Password: `anything`

## What You'll See

### Architect Dashboard
- **Task-Apnea Gauge**: Shows simulated cognitive load (0-100)
- **Biometric Metrics**: EEG, HRV, Respiration (simulated data)
- **Real-Time Updates**: Metrics change every 2 seconds
- **Status Indicator**: Shows Sentinel monitoring status

### The Hive (Partner Dashboard)
- **Monitoring Status**: Shows who you're monitoring (p0001)
- **Alert System**: Visual alerts when Task-Apnea score > 70
- **Gentle Interventions**: Send support notifications
- **Privacy Notice**: Explains limited data access

## API Testing

Test the backend API:

```bash
# Health check
curl http://localhost:3000/health

# Expected response:
# {
#   "status": "healthy",
#   "timestamp": "2026-01-29T...",
#   "services": {
#     "firebase": "disconnected",
#     "sentinel": "ready"
#   }
# }
```

## Next Steps

### For Full Features (Firebase Setup)

1. **Create Firebase Project**
   - Go to https://console.firebase.google.com/
   - Create a new project
   - Enable Firestore Database
   - Enable Authentication

2. **Configure Backend**
   ```bash
   cd backend
   # Download service account key from Firebase Console
   # Settings > Service Accounts > Generate New Private Key
   # Save as serviceAccountKey.json (don't commit!)
   
   # Update .env
   echo "GOOGLE_APPLICATION_CREDENTIALS=./serviceAccountKey.json" >> .env
   echo "FIREBASE_DATABASE_URL=https://your-project.firebaseio.com" >> .env
   echo "FIREBASE_STORAGE_BUCKET=your-project.appspot.com" >> .env
   ```

3. **Configure Dashboard**
   ```bash
   cd dashboard
   # Install Firebase CLI
   npm install -g firebase-tools
   
   # Configure Flutter Firebase
   flutterfire configure
   ```

4. **Restart Services**
   - Backend will now connect to Firebase
   - Dashboard will use real authentication

## Troubleshooting

**Backend won't start:**
- Check Node.js version: `node --version` (needs 18+)
- Try: `cd backend && rm -rf node_modules && npm install`

**Dashboard won't run:**
- Check Flutter: `flutter doctor`
- Try: `cd dashboard && flutter clean && flutter pub get`

**Port already in use:**
- Backend: Change `PORT` in `.env`
- Dashboard: `flutter run -d chrome --web-port=8080`

## Project Structure

```
indigosystems.health/
├── backend/         # Node.js API server
├── dashboard/       # Flutter web app
├── core/           # Sentinel logic
├── integrations/   # Device APIs
├── nodes/          # User configs
└── docs/           # Documentation
```

## Learn More

- [Full Documentation](README.md)
- [Architecture Guide](ARCHITECTURE.md)
- [Development Guide](DEVELOPMENT.md)
- [Backend API](backend/README.md)
- [Dashboard Guide](dashboard/README.md)

## Support

Having issues? Check:
1. [DEVELOPMENT.md](DEVELOPMENT.md) - Detailed setup
2. GitHub Issues - Report bugs
3. Documentation in `/docs`

---

**Ready to explore?** Log in with the demo accounts and watch the Task-Apnea gauge update in real-time! 🧠✨
