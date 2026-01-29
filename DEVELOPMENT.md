# IndigoSystems.health - Development Guide

## Monorepo Structure

This is a monorepo containing multiple interconnected projects:
- **Core**: Sentinel logic engine (Node.js)
- **Backend**: API server with Firebase (Node.js/Express)
- **Dashboard**: Web application (Flutter/Dart)
- **Integrations**: Device SDK wrappers
- **Docs**: Research and grant documentation

## Getting Started

### Prerequisites

Install the following:
- **Node.js** 18+ and npm: https://nodejs.org/
- **Flutter** 3.0+: https://flutter.dev/docs/get-started/install
- **Git**: https://git-scm.com/
- **Firebase CLI** (optional): `npm install -g firebase-tools`

### Initial Setup

```bash
# Clone the repository
git clone https://github.com/Neo190877/indigosystems.health.git
cd indigosystems.health

# Install all dependencies
npm run install:all

# Or manually:
cd backend && npm install && cd ..
cd dashboard && flutter pub get && cd ..
```

### Firebase Configuration

1. Create a Firebase project at https://console.firebase.google.com/
2. Enable Firestore Database
3. Enable Authentication
4. Download service account credentials

#### Backend Firebase Setup

```bash
cd backend
cp .env.example .env
# Edit .env and add your Firebase credentials
```

#### Dashboard Firebase Setup

```bash
cd dashboard
# Run flutterfire configure to set up Firebase for Flutter
flutterfire configure
```

## Running the Application

### Development Mode

**Terminal 1 - Backend:**
```bash
npm run dev:backend
# Or: cd backend && npm run dev
```

**Terminal 2 - Dashboard:**
```bash
npm run dev:dashboard
# Or: cd dashboard && flutter run -d chrome --web-port=5000
```

Access the application:
- **Dashboard**: http://localhost:5000
- **Backend API**: http://localhost:3000
- **Health Check**: http://localhost:3000/health

### Production Build

```bash
# Build backend (no build step needed, just run)
cd backend
npm start

# Build dashboard
cd dashboard
flutter build web
# Output: build/web/
```

## Project Structure

```
.
├── core/                   # Sentinel engine
│   └── sentinel.js        # Core logic
├── backend/               # API server
│   ├── server.js         # Express app
│   └── firebase.js       # Firebase config
├── dashboard/            # Flutter web app
│   └── lib/
│       ├── main.dart
│       ├── models/
│       ├── services/
│       ├── screens/
│       └── widgets/
├── integrations/         # Device integrations
│   ├── even-realities/
│   └── resmed/
├── nodes/                # User configurations
│   ├── p0001/
│   └── p0002/
└── docs/                 # Documentation
    ├── phd-research/
    └── grants/
```

## Development Workflow

### 1. Feature Development

```bash
# Create a feature branch
git checkout -b feature/my-feature

# Make changes
# Test changes locally

# Commit with descriptive message
git add .
git commit -m "feat: add new feature"

# Push to GitHub
git push origin feature/my-feature
```

### 2. Testing

```bash
# Backend tests
cd backend
npm test

# Flutter tests
cd dashboard
flutter test
```

### 3. Linting

```bash
# Backend linting
cd backend
npm run lint

# Flutter linting
cd dashboard
flutter analyze
```

## Environment Variables

### Backend `.env`

```bash
PORT=3000
NODE_ENV=development
ALLOWED_ORIGINS=http://localhost:5000

# Firebase
FIREBASE_SERVICE_ACCOUNT={"type":"service_account",...}
FIREBASE_DATABASE_URL=https://your-project.firebaseio.com
FIREBASE_STORAGE_BUCKET=your-project.appspot.com
```

### Dashboard (Firebase)

Configure via `flutterfire configure` or create `lib/firebase_options.dart` manually.

## Common Tasks

### Add New Dependency

**Backend:**
```bash
cd backend
npm install package-name
```

**Dashboard:**
```bash
cd dashboard
flutter pub add package_name
```

### Update Dependencies

```bash
# Backend
cd backend
npm update

# Dashboard
cd dashboard
flutter pub upgrade
```

### Clear Caches

```bash
# Backend
cd backend
rm -rf node_modules package-lock.json
npm install

# Dashboard
cd dashboard
flutter clean
flutter pub get
```

## Debugging

### Backend Debugging

```bash
# Enable debug logging
NODE_ENV=development npm run dev

# Use node debugger
node --inspect server.js
```

### Dashboard Debugging

```bash
# Run with verbose output
flutter run -d chrome -v

# Use Flutter DevTools
flutter pub global activate devtools
flutter pub global run devtools
```

## Security Notes

⚠️ **NEVER commit**:
- `.env` files
- Firebase credentials
- Service account keys
- Biometric data
- Patient information

These are all blocked by `.gitignore`, but be vigilant!

## Deployment

### Backend Deployment

**Firebase Functions:**
```bash
firebase init functions
firebase deploy --only functions
```

**Docker:**
```bash
cd backend
docker build -t indigosystems-backend .
docker run -p 3000:3000 --env-file .env indigosystems-backend
```

### Dashboard Deployment

**Firebase Hosting:**
```bash
cd dashboard
flutter build web
firebase init hosting
firebase deploy --only hosting
```

**Static Hosting:**
```bash
cd dashboard
flutter build web
# Deploy build/web/ directory to your hosting provider
```

## Troubleshooting

### Backend won't start
- Check Node.js version: `node --version` (should be 18+)
- Verify dependencies: `cd backend && npm install`
- Check port availability: `lsof -i :3000`

### Dashboard build errors
- Flutter version: `flutter --version` (should be 3.0+)
- Clean and rebuild: `flutter clean && flutter pub get`
- Check for platform-specific issues in error messages

### Firebase connection issues
- Verify credentials in `.env`
- Check Firebase console for service status
- Ensure Firestore and Auth are enabled

## Resources

- [Node.js Documentation](https://nodejs.org/docs)
- [Flutter Documentation](https://flutter.dev/docs)
- [Firebase Documentation](https://firebase.google.com/docs)
- [Express.js Guide](https://expressjs.com/en/guide/routing.html)

## Support

For issues or questions:
1. Check existing documentation in `/docs`
2. Search GitHub issues
3. Create a new issue with detailed description

---

Happy coding! 🧠✨
