# IndigoSystems.health Dashboard

Flutter Web dashboard for the Neural-Somatic OS

## Features

- **User Authentication**: Firebase Authentication integration
- **Real-time Monitoring**: Live biometric data visualization
- **Task-Apnea Gauge**: Visual representation of cognitive load
- **Role-Based Views**:
  - **Architect Dashboard**: Personal monitoring and metrics
  - **The Hive Dashboard**: Caregiver "Invisible Care" interface
- **Responsive Design**: Works on desktop, tablet, and mobile
- **Dark Theme**: Optimized for extended viewing

## Getting Started

### Prerequisites

- Flutter SDK 3.0+
- Dart SDK 3.0+
- Firebase project (for production)

### Installation

```bash
cd dashboard
flutter pub get
```

### Configuration

#### Firebase Setup (Optional for Development)

1. Create a Firebase project at https://console.firebase.google.com/
2. Enable Authentication and Firestore
3. Download `google-services.json` (Android) and `GoogleService-Info.plist` (iOS)
4. Run `flutterfire configure` to generate `firebase_options.dart`

**Note**: The app includes mock authentication for development and will work without Firebase configuration.

### Running

```bash
# Development server
flutter run -d chrome

# Or specify a port
flutter run -d chrome --web-port=5000
```

### Building for Production

```bash
# Build web app
flutter build web

# Output will be in: build/web/
```

## Architecture

```
lib/
├── main.dart              # App entry point
├── models/
│   └── models.dart        # Data models
├── services/
│   ├── auth_service.dart      # Authentication
│   └── sentinel_service.dart  # Backend communication
├── screens/
│   ├── login_screen.dart          # Login page
│   ├── dashboard_screen.dart      # Architect dashboard
│   └── hive_dashboard_screen.dart # Partner dashboard
└── widgets/
    ├── metric_card.dart       # Metric display card
    └── task_apnea_gauge.dart  # Circular gauge widget
```

## User Roles

### Architect (p0001)
- Personal biometric monitoring
- Full access to own metrics
- Task-Apnea detection and alerts
- Somatic grounding interventions

### Partner (p0002) - "The Hive"
- Caregiver dashboard
- High-level alerts only
- No access to raw biometric data
- "Invisible Care" philosophy
- Gentle intervention capabilities

## Demo Accounts

For development/testing:

```
Architect:
  Email: architect@indigo.local
  Password: any

Partner:
  Email: partner@indigo.local
  Password: any
```

## Key Components

### Task-Apnea Gauge
Circular gauge showing cognitive load score (0-100):
- **Green (0-30)**: Optimal
- **Light Green (30-50)**: Moderate
- **Orange (50-70)**: Elevated
- **Red (70-100)**: High - Intervention needed

### Metric Cards
Real-time display of:
- Cognitive Load
- Heart Rate Variability (HRV)
- Respiration Rate
- EEG Beta Waves

### The Hive Interface
Caregiver-specific features:
- Minimal data display (privacy-first)
- Alert notifications
- Gentle intervention tools
- Boundary settings

## Backend Integration

The dashboard connects to the Node.js backend:

```dart
// Configure backend URL in sentinel_service.dart
final String _baseUrl = 'http://localhost:3000/api';
```

For production, update to your deployed backend URL.

## State Management

Uses **Provider** for state management:
- `AuthService`: User authentication state
- `SentinelService`: Biometric data and monitoring state

## Theme

Custom dark theme with Indigo accent:
- Primary Color: `#4B0082` (Indigo)
- Background: `#0A0A0A`
- Cards: `#1A1A1A`
- Typography: Google Fonts Inter

## Development Mode

The app includes simulation mode for development:
- Mock authentication
- Simulated biometric data updates
- No backend required for basic testing

To enable real backend:
1. Start the backend server
2. Update `_baseUrl` in `sentinel_service.dart`
3. Uncomment Firebase initialization in `main.dart`
4. Configure Firebase credentials

## Deployment

### Firebase Hosting

```bash
# Install Firebase CLI
npm install -g firebase-tools

# Login
firebase login

# Initialize hosting
firebase init hosting

# Deploy
flutter build web
firebase deploy --only hosting
```

### Other Platforms
- **Netlify**: Deploy `build/web/` directory
- **Vercel**: Deploy Flutter web app
- **AWS S3 + CloudFront**: Static site hosting

## Privacy & Security

- No biometric data stored in local storage
- HTTPS required for production
- Firebase security rules configured
- Role-based access control
- Session timeout handling

## Troubleshooting

**CORS issues with backend**:
- Ensure backend CORS is configured for your domain
- In development, backend allows `http://localhost:5000`

**Firebase connection errors**:
- Check `firebase_options.dart` configuration
- Verify Firebase project settings
- Ensure Firestore and Auth are enabled

**Build errors**:
```bash
flutter clean
flutter pub get
flutter pub upgrade
```

## License

UNLICENSED - Proprietary
