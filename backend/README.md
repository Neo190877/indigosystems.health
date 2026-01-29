# IndigoSystems.health Backend

Node.js backend server with Firebase integration for the Neural-Somatic OS.

## Features

- **Real-time Biometric Processing**: Stream biometric data through Sentinel engine
- **Firebase Integration**: Firestore for data persistence, Authentication for security
- **RESTful API**: Clean API endpoints for frontend communication
- **WebSocket Support**: Real-time updates for dashboard
- **Security**: Helmet, CORS, rate limiting, JWT authentication
- **Scalable**: Designed for cloud deployment (Firebase, GCP, AWS)

## Architecture

```
┌─────────────────┐
│   Dashboard     │ (Flutter Web)
│   (Frontend)    │
└────────┬────────┘
         │ HTTPS/WSS
         ▼
┌─────────────────┐
│  Backend Server │ (Node.js/Express)
│  ┌───────────┐  │
│  │ Sentinel  │  │ (Core logic)
│  └───────────┘  │
└────────┬────────┘
         │
         ▼
┌─────────────────┐
│    Firebase     │
│  ┌───────────┐  │
│  │ Firestore │  │ (Data)
│  │   Auth    │  │ (Users)
│  │  Storage  │  │ (Files)
│  └───────────┘  │
└─────────────────┘
```

## Setup

### Prerequisites
- Node.js 18+
- Firebase project
- Service account credentials

### Installation

```bash
cd backend
npm install
```

### Configuration

Create `.env` file:

```bash
# Server
PORT=3000
NODE_ENV=development
ALLOWED_ORIGINS=http://localhost:5000,https://your-app.com

# Firebase
FIREBASE_SERVICE_ACCOUNT={"type":"service_account",...}
# OR use file path:
# GOOGLE_APPLICATION_CREDENTIALS=/path/to/serviceAccount.json

FIREBASE_DATABASE_URL=https://your-project.firebaseio.com
FIREBASE_STORAGE_BUCKET=your-project.appspot.com
```

**⚠️ Never commit `.env` or service account files to git!**

### Running

```bash
# Development with auto-reload
npm run dev

# Production
npm start
```

## API Endpoints

### Health Check
```
GET /health
```

### Authentication
All `/api/*` endpoints require Firebase JWT token:
```
Authorization: Bearer <firebase-id-token>
```

### Sentinel Control

**Start Monitoring**
```
POST /api/sentinel/start
Body: {
  "userId": "p0001",
  "config": {
    "mode": "continuous",
    "thresholds": "adaptive"
  }
}
```

**Stop Monitoring**
```
POST /api/sentinel/stop
Body: { "userId": "p0001" }
```

**Get State**
```
GET /api/sentinel/state?userId=p0001
```

### Biometric Data

**Submit Data**
```
POST /api/biometric/data
Body: {
  "userId": "p0001",
  "data": {
    "eeg": { "alpha": 10, "beta": 15, "theta": 8 },
    "hrv": 65,
    "respiration": { "rate": 14 }
  }
}
```

### Events

**Get History**
```
GET /api/events/history?userId=p0001&limit=100
```

## Firebase Schema

### Collections

**users**
```json
{
  "userId": "p0001",
  "email": "user@example.com",
  "role": "Architect",
  "config": { ... },
  "createdAt": "timestamp"
}
```

**events**
```json
{
  "userId": "p0001",
  "type": "taskApneaUpdate",
  "data": {
    "score": 75,
    "indicators": { ... }
  },
  "timestamp": "timestamp"
}
```

**sessions**
```json
{
  "userId": "p0001",
  "startTime": "timestamp",
  "endTime": "timestamp",
  "metrics": { ... }
}
```

## Security

- All endpoints except `/health` require authentication
- Rate limiting: 100 requests per 15 minutes per IP
- CORS configured for specific origins
- Helmet.js security headers
- Input validation and sanitization
- No biometric data logged to console in production

## Deployment

### Firebase Functions (Recommended)
```bash
firebase init functions
firebase deploy --only functions
```

### Docker
```bash
docker build -t indigosystems-backend .
docker run -p 3000:3000 --env-file .env indigosystems-backend
```

### Cloud Platforms
- **GCP Cloud Run**: Containerized deployment
- **AWS Lambda**: Serverless with API Gateway
- **Heroku**: Platform-as-a-service

## Development

### Testing
```bash
npm test
```

### Linting
```bash
npm run lint
```

## Privacy & Compliance

- **HIPAA**: All PHI encrypted at rest and in transit
- **GDPR**: Right to data export and deletion
- **Data Minimization**: Only essential data collected
- **Encryption**: TLS 1.3 for transport, AES-256 for storage
- **Audit Logging**: All data access logged

## Troubleshooting

**Firebase connection issues**:
- Verify service account credentials
- Check Firebase project settings
- Ensure Firestore database created

**Authentication failures**:
- Verify JWT token not expired
- Check Firebase Auth enabled
- Confirm user exists in Firebase Auth

## License

UNLICENSED - Proprietary
