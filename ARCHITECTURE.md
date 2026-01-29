# IndigoSystems.health - System Architecture

## Overview

IndigoSystems.health is a Neural-Somatic Operating System designed to detect and mitigate Task-Apnea in neurodivergent individuals through real-time biometric monitoring and somatic grounding interventions.

## High-Level Architecture

```
┌─────────────────────────────────────────────────────────────────┐
│                    IndigoSystems.health                         │
│                   Neural-Somatic OS                             │
└─────────────────────────────────────────────────────────────────┘
                              │
        ┌─────────────────────┼─────────────────────┐
        │                     │                     │
        ▼                     ▼                     ▼
┌──────────────┐    ┌──────────────┐    ┌──────────────┐
│  Dashboard   │    │   Backend    │    │ Integrations │
│ (Flutter Web)│◄───┤  (Node.js)   │◄───┤   (Devices)  │
└──────────────┘    └──────────────┘    └──────────────┘
       │                    │                    │
       │                    ▼                    │
       │            ┌──────────────┐            │
       │            │   Firebase   │            │
       │            │ (Auth + DB)  │            │
       │            └──────────────┘            │
       │                                        │
       ▼                                        ▼
┌──────────────┐                      ┌──────────────┐
│ Core Logic   │                      │   Sensors    │
│  (Sentinel)  │                      │  • EEG/BCI   │
│              │                      │  • Wearables │
└──────────────┘                      │  • AR HUD    │
                                      │  • Sleep     │
                                      └──────────────┘
```

## Component Architecture

### 1. Frontend Layer (Dashboard)

**Technology**: Flutter/Dart Web Application

```
Dashboard (Flutter Web)
├── Auth Module
│   └── Login/Registration with Firebase Auth
├── Architect Dashboard
│   ├── Task-Apnea Gauge (real-time)
│   ├── Biometric Metrics Display
│   ├── Historical Trends
│   └── Intervention Controls
└── The Hive (Partner Dashboard)
    ├── High-Level Alerts Only
    ├── Privacy-Preserving View
    ├── Gentle Intervention Tools
    └── Communication Channel
```

**Key Features**:
- Dual-view interface (Architect vs Partner)
- Real-time metric visualization
- Mock data for development
- Responsive design (desktop/tablet/mobile)
- Dark theme optimized for extended use

### 2. Backend Layer

**Technology**: Node.js + Express + Firebase

```
Backend (Node.js/Express)
├── API Server
│   ├── Health Check Endpoint
│   ├── Sentinel Control Endpoints
│   │   ├── Start Monitoring
│   │   ├── Stop Monitoring
│   │   └── Get Current State
│   ├── Biometric Data Submission
│   └── Event History Retrieval
├── Firebase Integration
│   ├── Firestore (Data Persistence)
│   ├── Auth (Token Verification)
│   └── Storage (Optional: Files)
├── Security Layer
│   ├── Helmet (Security Headers)
│   ├── CORS (Cross-Origin Control)
│   ├── Rate Limiting
│   └── JWT Authentication
└── Core Logic Integration
    └── Sentinel Engine
```

**API Endpoints**:
- `GET /health` - Health check
- `POST /api/sentinel/start` - Start monitoring
- `POST /api/sentinel/stop` - Stop monitoring
- `GET /api/sentinel/state` - Get current state
- `POST /api/biometric/data` - Submit biometric data
- `GET /api/events/history` - Fetch event history

### 3. Core Logic Layer

**Technology**: Node.js Module

```
Core (Sentinel Engine)
├── Biometric Processing
│   ├── EEG Analysis (Alpha, Beta, Theta)
│   ├── HRV Monitoring
│   ├── Respiration Pattern Detection
│   └── Multi-Modal Integration
├── Task-Apnea Detection
│   ├── Cognitive Load Calculation
│   ├── Adaptive Thresholds
│   ├── Pattern Recognition
│   └── Real-Time Scoring (0-100)
├── Event Management
│   ├── Event Emission (Node EventEmitter)
│   ├── State Tracking
│   └── Baseline Management
└── Intervention Triggering
    ├── Severity Assessment
    ├── Grounding Protocol Activation
    └── Caregiver Notification
```

**Algorithm Flow**:
```
Biometric Input → Process → Calculate Load → Detect Apnea → Trigger Alert
                                                   ↓
                                            Update Dashboard
                                                   ↓
                                          Log to Firebase
```

### 4. Integration Layer

**Even Realities G2 (AR HUD)**:
```
Even Realities Integration
├── Visual Notification System
│   ├── Peripheral Alerts (Amber Glow)
│   ├── Breathing Guide Overlay
│   └── Partner Communication Display
└── SDK Wrapper (Placeholder)
    └── Awaiting Official SDK Release
```

**ResMed API (Sleep Monitoring)**:
```
ResMed Integration
├── Sleep Data Retrieval
│   ├── AHI (Apnea-Hypopnea Index)
│   ├── Sleep Stages
│   ├── Respiration Patterns
│   └── Device Compliance
└── Correlation Analysis
    └── Sleep Quality ↔ Daytime Task-Apnea
```

### 5. Data Layer

**Firebase Firestore Schema**:

```
firestore/
├── users/
│   └── {userId}/
│       ├── email: string
│       ├── role: string ('Architect' | 'Partner')
│       ├── config: object
│       └── createdAt: timestamp
├── events/
│   └── {eventId}/
│       ├── userId: string
│       ├── type: string
│       ├── data: object
│       └── timestamp: timestamp
└── sessions/
    └── {sessionId}/
        ├── userId: string
        ├── startTime: timestamp
        ├── endTime: timestamp
        └── metrics: object
```

### 6. User Configuration Layer

**Node Personas**:

```
nodes/
├── p0001/ (Architect)
│   ├── Role: Primary User
│   ├── Cognitive Profile: Systems Thinker
│   ├── Neurodivergent: ADHD + ASD traits
│   ├── Biometric Baselines: Personalized
│   └── Devices: AR HUD + Wearables + Sleep
└── p0002/ (Partner)
    ├── Role: Caregiver
    ├── Interface: The Hive Dashboard
    ├── Permissions: High-Level Alerts Only
    ├── Philosophy: "Invisible Care"
    └── Communication: Bi-Directional
```

## Data Flow

### Real-Time Monitoring Flow

```
1. Sensor Data Collection
   (EEG, HRV, Respiration)
          ↓
2. Integration Layer
   (Device APIs)
          ↓
3. Backend API
   (POST /api/biometric/data)
          ↓
4. Sentinel Engine
   (Core Processing)
          ↓
5. Task-Apnea Detection
   (Score Calculation)
          ↓
6. Event Emission
   (If threshold exceeded)
          ↓
7. Dashboard Update
   (Real-Time WebSocket)
          ↓
8. Intervention Trigger
   (AR HUD + Notification)
```

### Authentication Flow

```
1. User Login (Dashboard)
   (Email + Password)
          ↓
2. Firebase Auth
   (Token Generation)
          ↓
3. Backend Verification
   (JWT Validation)
          ↓
4. Role-Based Routing
   (Architect → Dashboard)
   (Partner → The Hive)
```

## Security Architecture

### Data Protection Layers

1. **Transport Security**
   - TLS 1.3 encryption
   - HTTPS only in production
   - Secure WebSocket (WSS)

2. **Authentication & Authorization**
   - Firebase JWT tokens
   - Role-based access control (RBAC)
   - Token refresh mechanism

3. **Data Encryption**
   - At-rest encryption (Firebase)
   - End-to-end for biometric data
   - No plaintext in logs

4. **Privacy Controls**
   - Caregiver view restrictions
   - User data sovereignty
   - Right to deletion (GDPR)
   - HIPAA compliance patterns

5. **Repository Security**
   - Comprehensive .gitignore
   - No credentials in code
   - Environment variable isolation
   - Secrets management

## Deployment Architecture

### Development Environment

```
localhost:3000      ← Backend Server
localhost:5000      ← Dashboard
Firebase Emulators  ← Local Firebase
```

### Production Environment

```
Firebase Functions  ← Backend (Serverless)
Firebase Hosting    ← Dashboard (Static)
Firebase Firestore  ← Database
Firebase Auth       ← Authentication
Cloud CDN           ← Global Distribution
```

## Technology Stack Summary

| Layer | Technology | Purpose |
|-------|-----------|---------|
| Frontend | Flutter/Dart | Web dashboard |
| Backend | Node.js + Express | API server |
| Database | Firebase Firestore | NoSQL data store |
| Authentication | Firebase Auth | User management |
| State Management | Provider | Flutter state |
| Real-Time | WebSocket | Live updates |
| Integrations | REST APIs | Device connections |
| Deployment | Firebase | Hosting + Functions |

## Performance Considerations

- **Real-Time Processing**: Sub-second latency for biometric data
- **Scalability**: Serverless architecture for dynamic scaling
- **Caching**: Client-side state caching
- **Rate Limiting**: 100 req/15min per IP
- **Data Minimization**: Only essential data transmitted

## Future Enhancements

1. **Machine Learning**
   - Personalized baseline learning
   - Predictive Task-Apnea detection
   - Pattern recognition improvements

2. **Additional Integrations**
   - More EEG/BCI devices
   - Additional wearables
   - Third-party health platforms

3. **Enhanced Analytics**
   - Long-term trend analysis
   - Correlation studies
   - Efficacy measurements

4. **Community Features**
   - Anonymized data sharing
   - Research participation
   - Community support

---

*This architecture is designed for research and personal use. Always consult healthcare professionals for medical decisions.*
