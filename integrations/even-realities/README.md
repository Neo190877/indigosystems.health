# Even Realities G2 Integration

AR HUD integration for IndigoSystems.health

## Overview

The Even Realities G2 integration provides:
- **Visual Notifications**: Subtle, peripheral alerts for Task-Apnea detection
- **HUD Display**: Real-time biometric feedback
- **Caregiver Overlay**: "The Hive" visual communication channel
- **Somatic Cues**: Breathing guides and grounding exercises

## SDK Status

⚠️ **In Development**: Even Realities G2 SDK integration is currently under development.

This module is a placeholder for future SDK integration. The Even Realities G2 represents next-generation AR glasses designed for everyday use.

## Planned Features

### 1. Task-Apnea Alerts
- Peripheral amber glow for awareness
- Gentle escalation if unaddressed
- Breathing pattern visualization

### 2. Somatic Grounding Visualization
- Box breathing guide (4-4-4-4 pattern)
- Progressive relaxation cues
- Transition reminders

### 3. The Hive Integration
- Non-intrusive partner communication
- Shared awareness indicators
- Emergency contact overlay

## Configuration

```javascript
// Example configuration (SDK-dependent)
const arConfig = {
  deviceType: 'even-realities-g2',
  hudPosition: 'peripheral-right',
  opacity: 0.7,
  colorScheme: 'amber',
  notificationStyle: 'gentle-pulse'
};
```

## Privacy & Security

- All data processing happens locally when possible
- No raw biometric data transmitted to AR device
- Only processed alerts and notifications sent
- User can disable at any time
- Credentials stored securely (never in git)

## Development Setup

```bash
# Credentials required (not in repository)
# Create: integrations/even-realities/credentials/api-key.json

{
  "apiKey": "your-api-key",
  "deviceId": "your-device-id",
  "apiEndpoint": "https://api.evenrealities.com/v1"
}
```

## Resources

- Even Realities G2: https://www.evenrealities.com/
- SDK Documentation: [Pending official release]

## Status Log

- **2026-01-29**: Initial integration module created
- Awaiting SDK availability from Even Realities
