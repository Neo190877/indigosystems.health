# ResMed API Integration

Sleep apnea monitoring integration for IndigoSystems.health

## Overview

The ResMed integration connects to ResMed devices (e.g., AirSense series) to:
- **Track Sleep Apnea Events**: Monitor nighttime respiratory patterns
- **Analyze Sleep Quality**: Correlate with daytime cognitive function
- **Detect Patterns**: Link sleep apnea to Task-Apnea during waking hours
- **Holistic View**: Understand the full circadian impact on neurodivergent burnout

## Why ResMed Integration?

Research suggests connections between:
- Sleep-disordered breathing and cognitive performance
- Sleep quality and ADHD symptom severity
- Apnea patterns and daytime executive function
- Sleep fragmentation and neurodivergent burnout

## API Access

ResMed provides patient data access through myAir and clinical APIs.

### Setup Requirements

1. **Patient Account**: User must have ResMed myAir account
2. **Device Registration**: Compatible ResMed device (AirSense 10/11)
3. **API Credentials**: OAuth tokens for API access
4. **Consent**: HIPAA-compliant patient authorization

## Data Points

### Sleep Metrics
- **AHI** (Apnea-Hypopnea Index): Events per hour
- **Usage Hours**: Device compliance
- **Mask Fit**: Seal quality score
- **Leak Rate**: Air leak detection

### Respiratory Patterns
- **Respiration Rate**: Breaths per minute
- **Tidal Volume**: Breath depth
- **Minute Ventilation**: Overall respiratory efficiency
- **Flow Limitations**: Partial obstruction events

### Sleep Quality
- **Sleep Stages**: REM, deep, light sleep
- **Fragmentation**: Wake events
- **Total Sleep Time**: Duration
- **Sleep Efficiency**: Time asleep vs. in bed

## Privacy & Compliance

🔒 **HIPAA-Compliant**: All sleep and medical data handling
- Encrypted storage and transmission
- Patient consent required
- Minimal data retention
- Audit logging
- No data in version control

## Configuration

```javascript
// Example: ResMed API client (requires credentials)
const resmed = new ResMedClient({
  clientId: process.env.RESMED_CLIENT_ID,
  clientSecret: process.env.RESMED_CLIENT_SECRET,
  patientId: 'p0001'
});

// Fetch last night's sleep data
const sleepData = await resmed.getSleepSession('latest');
```

## Correlation Analysis

The system correlates sleep data with daytime metrics:

```
Poor Sleep Quality → ↑ Task-Apnea Risk
High AHI → ↓ Cognitive Reserve
Fragmented Sleep → ↑ Executive Dysfunction
```

## Development Setup

```bash
# Create credentials file (not in repository)
# integrations/resmed/credentials/oauth.json

{
  "clientId": "your-client-id",
  "clientSecret": "your-client-secret",
  "redirectUri": "https://your-app.com/oauth/callback",
  "scopes": ["sleep-data", "device-data"]
}
```

## API Documentation

- ResMed Developer Portal: https://developer.resmed.com/
- myAir Patient Portal: https://myair.resmed.com/
- OAuth 2.0 Authentication

## Status Log

- **2026-01-29**: Initial integration module created
- API credentials pending user authorization
