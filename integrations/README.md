# Integrations

External device and API integrations for IndigoSystems.health

## Modules

### Even Realities G2 - AR HUD
Integration with Even Realities G2 AR glasses for:
- Visual notifications and alerts
- Peripheral HUD display
- Somatic grounding visual cues
- "The Hive" caregiver communication overlay

**Status**: SDK integration in development  
**Documentation**: See `/integrations/even-realities/`

### ResMed API - Sleep & Apnea Monitoring
Integration with ResMed devices for:
- Sleep apnea event tracking
- Sleep stage analysis
- Respiration patterns
- Correlation with daytime Task-Apnea

**Status**: API integration in development  
**Documentation**: See `/integrations/resmed/`

## Security & Privacy

All integrations follow strict privacy protocols:
- ✅ End-to-end encryption
- ✅ Local processing where possible
- ✅ Minimal data transmission
- ✅ User consent required
- ✅ HIPAA compliance
- ✅ No data committed to version control

## Configuration

Each integration requires API credentials stored securely:

```bash
# NEVER commit these files - they're in .gitignore
/integrations/even-realities/credentials/
/integrations/resmed/credentials/
```

Use environment variables or secure credential storage (e.g., Firebase Secret Manager).

## Adding New Integrations

1. Create subdirectory: `/integrations/[device-name]/`
2. Add README with integration details
3. Implement SDK wrapper with error handling
4. Add credentials to `.gitignore` patterns
5. Document in main integrations README
