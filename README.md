# IndigoSystems.health

> **A Sovereign Neural-Somatic OS**  
> Mitigating Task-Apnea and neurodivergent burnout through real-time biometric monitoring, somatic grounding, and "Invisible Care"

[![Status](https://img.shields.io/badge/status-alpha-yellow)]()
[![Tech](https://img.shields.io/badge/tech-BCI%20%7C%20AR%20%7C%20Firebase-blue)]()
[![License](https://img.shields.io/badge/license-UNLICENSED-red)]()

## Overview

IndigoSystems.health is a **Neural-Somatic Operating System** that integrates:
- **BCI/EEG** biometric monitoring
- **AR HUD** (Even Realities G2) for ambient notifications
- **Real-time Task-Apnea detection** algorithm
- **Somatic grounding interventions** for neurodivergent wellbeing
- **"The Hive"** - A caregiver dashboard implementing "Invisible Care"

### The Challenge: Task-Apnea

**Task-Apnea** is the unconscious breath-holding that occurs during intense cognitive work, particularly affecting neurodivergent individuals (ADHD, ASD). This physiological stress pattern contributes to:
- Executive dysfunction
- Burnout and exhaustion
- Inflammation and health impacts
- Reduced cognitive capacity

IndigoSystems.health detects these patterns in real-time and provides gentle, somatic interventions to restore regulation.

## 🏗️ Monorepo Structure

```
indigosystems.health/
├── core/                      # Sentinel logic engine
│   ├── sentinel.js           # Core Task-Apnea detection
│   └── package.json
│
├── nodes/                     # User persona configurations
│   ├── p0001/                # Architect (primary user)
│   │   ├── config.json
│   │   └── README.md
│   └── p0002/                # Partner (caregiver)
│       ├── config.json
│       └── README.md
│
├── integrations/              # External device integrations
│   ├── even-realities/       # AR HUD (Even Realities G2)
│   │   ├── index.js
│   │   └── README.md
│   └── resmed/               # Sleep apnea monitoring (ResMed API)
│       ├── index.js
│       └── README.md
│
├── backend/                   # Node.js backend + Firebase
│   ├── server.js             # Express API server
│   ├── firebase.js           # Firebase Admin SDK
│   ├── package.json
│   └── README.md
│
├── dashboard/                 # Flutter/Dart web dashboard
│   ├── lib/
│   │   ├── main.dart
│   │   ├── models/
│   │   ├── services/
│   │   ├── screens/
│   │   └── widgets/
│   ├── pubspec.yaml
│   └── README.md
│
└── docs/                      # Research & grants
    ├── phd-research/         # Academic research
    ├── grants/               # Grant documentation
    └── README.md
```

## 🚀 Quick Start

### Prerequisites
- **Node.js** 18+ (for backend)
- **Flutter** 3.0+ (for dashboard)
- **Firebase** project (optional for development)

### 1. Backend Setup

```bash
cd backend
npm install
cp .env.example .env
# Edit .env with your Firebase credentials
npm run dev
```

Backend runs on `http://localhost:3000`

### 2. Dashboard Setup

```bash
cd dashboard
flutter pub get
flutter run -d chrome --web-port=5000
```

Dashboard runs on `http://localhost:5000`

### 3. Development Mode

The system includes mock data and simulated biometric streams for development without real sensors.

## 🧠 Key Components

### Sentinel Engine (`/core`)
The heart of the system. Processes multimodal biometric data to detect Task-Apnea:
- EEG (alpha, beta, theta waves)
- Heart Rate Variability (HRV)
- Respiration patterns
- Cognitive load calculation

### The Hive (`/dashboard` - Partner view)
**"Invisible Care"** dashboard for caregivers:
- High-level awareness without overwhelming detail
- Privacy-first: no raw biometric data access
- Gentle intervention tools
- Respects autonomy and boundaries

### Integrations (`/integrations`)
- **Even Realities G2**: AR glasses for ambient notifications
- **ResMed API**: Sleep apnea correlation analysis

## 🔒 Security & Privacy

**CRITICAL**: This system handles sensitive health information.

- ✅ **HIPAA-compliant** architecture
- ✅ **End-to-end encryption** for all biometric data
- ✅ **Comprehensive .gitignore** blocks all sensitive files
- ✅ **No biometric data in version control**
- ✅ **Role-based access control**
- ✅ **User data sovereignty**

See [`.gitignore`](.gitignore) for excluded file patterns.

## 📚 Technology Stack

### Backend
- **Node.js** + Express
- **Firebase** (Firestore, Auth, Hosting)
- **WebSocket** for real-time updates

### Frontend
- **Flutter/Dart** web application
- **Provider** state management
- **fl_chart** for data visualization

### Integrations
- **BCI/EEG**: Consumer devices (Muse, OpenBCI)
- **Wearables**: Apple Watch, Polar H10
- **AR HUD**: Even Realities G2
- **Sleep Tracking**: ResMed devices

## 🎯 Use Cases

### 1. Personal Monitoring (Architect)
Real-time awareness of cognitive state during deep work, with gentle grounding reminders.

### 2. Caregiver Support (Partner)
Non-intrusive awareness of loved one's wellbeing, enabling supportive interventions without surveillance.

### 3. Research
PhD-level studies on Task-Apnea, neurodivergent burnout, and somatic intervention effectiveness.

## 📖 Documentation

- [Core Sentinel Logic](/core/README.md)
- [Backend API](/backend/README.md)
- [Dashboard Guide](/dashboard/README.md)
- [Integrations](/integrations/README.md)
- [Research](/docs/README.md)

## 🔬 Research & Vision

IndigoSystems.health emerges from lived experience with neurodivergent burnout and systemic health impacts. The goal is to:

1. **Understand** the physiological patterns of Task-Apnea
2. **Detect** these patterns in real-time using accessible technology
3. **Intervene** with somatic grounding that respects autonomy
4. **Support** sustainable productivity and wellbeing

This is **neurodiversity-affirming** technology—not about "fixing" or "normalizing," but about understanding and supporting different nervous systems.

## 🤝 Contributing

This is currently a personal research project. Academic collaborators interested in:
- Task-Apnea phenomenon research
- Neurodivergent assistive technology
- Biometric HCI design
- Caregiver relationship dynamics

Please see `/docs` for research collaboration information.

## ⚖️ License

**UNLICENSED** - This is proprietary research software handling sensitive health data.

Academic use by collaborators may be negotiated. Contact via GitHub issues.

## 🙏 Acknowledgments

- The neurodivergent community for lived experience insights
- Research on somatic interventions and nervous system regulation
- Open source BCI/EEG tools and communities
- Partners and caregivers practicing "Invisible Care"

---

**⚠️ Disclaimer**: This is experimental research software, not a medical device. Always consult healthcare professionals for medical advice.
