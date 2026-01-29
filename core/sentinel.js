/**
 * Sentinel - Core Logic Engine for IndigoSystems.health
 * 
 * Real-time biometric monitoring and Task-Apnea detection
 * for neurodivergent burnout mitigation through somatic grounding.
 * 
 * @module core/sentinel
 */

const EventEmitter = require('events');

/**
 * Sentinel Engine - Central nervous system of the Neural-Somatic OS
 */
class Sentinel extends EventEmitter {
  constructor(config = {}) {
    super();
    
    this.config = {
      userId: config.userId || 'anonymous',
      mode: config.mode || 'continuous', // 'continuous' | 'periodic' | 'ondemand'
      thresholds: config.thresholds || 'adaptive', // 'adaptive' | 'fixed'
      samplingRate: config.samplingRate || 250, // Hz for EEG/BCI
      ...config
    };
    
    this.state = {
      isMonitoring: false,
      lastUpdate: null,
      biometricBaseline: null,
      taskApneaScore: 0,
      somaticGroundingActive: false
    };
    
    this.metrics = {
      eegAlpha: 0,
      eegBeta: 0,
      eegTheta: 0,
      heartRateVariability: 0,
      respirationRate: 0,
      cognitiveLoad: 0
    };
  }

  /**
   * Initialize the Sentinel monitoring system
   */
  async initialize() {
    console.log(`[Sentinel] Initializing for user: ${this.config.userId}`);
    
    // Load user baseline if exists
    await this.loadBaseline();
    
    this.state.isMonitoring = true;
    this.emit('initialized', { userId: this.config.userId });
    
    return this;
  }

  /**
   * Process incoming biometric data stream
   * @param {Object} data - Raw biometric data
   */
  processBiometricData(data) {
    if (!this.state.isMonitoring) {
      console.warn('[Sentinel] Received data while not monitoring');
      return;
    }

    this.state.lastUpdate = new Date();
    
    // Update metrics from incoming data
    if (data.eeg) {
      this.metrics.eegAlpha = data.eeg.alpha || this.metrics.eegAlpha;
      this.metrics.eegBeta = data.eeg.beta || this.metrics.eegBeta;
      this.metrics.eegTheta = data.eeg.theta || this.metrics.eegTheta;
    }
    
    if (data.hrv) {
      this.metrics.heartRateVariability = data.hrv;
    }
    
    if (data.respiration) {
      this.metrics.respirationRate = data.respiration.rate;
    }
    
    // Calculate cognitive load
    this.calculateCognitiveLoad();
    
    // Detect Task-Apnea patterns
    this.detectTaskApnea();
    
    this.emit('dataProcessed', {
      timestamp: this.state.lastUpdate,
      metrics: this.metrics
    });
  }

  /**
   * Calculate cognitive load from multimodal biometric signals
   */
  calculateCognitiveLoad() {
    // Simplified cognitive load calculation
    // In production: use ML model trained on individual patterns
    
    const betaAlphaRatio = this.metrics.eegBeta / (this.metrics.eegAlpha || 1);
    const hrvFactor = Math.max(0, 1 - (this.metrics.heartRateVariability / 100));
    
    this.metrics.cognitiveLoad = (betaAlphaRatio * 0.6 + hrvFactor * 0.4);
    
    return this.metrics.cognitiveLoad;
  }

  /**
   * Detect Task-Apnea: cognitive overload leading to breath-holding
   */
  detectTaskApnea() {
    const threshold = this.getAdaptiveThreshold();
    
    // Task-Apnea detection algorithm
    const apneaIndicators = {
      highCognitiveLoad: this.metrics.cognitiveLoad > threshold.cognitiveLoad,
      lowHRV: this.metrics.heartRateVariability < threshold.hrv,
      irregularRespiration: this.metrics.respirationRate < threshold.respiration,
      sustainedBeta: this.metrics.eegBeta > threshold.eegBeta
    };
    
    // Count active indicators
    const activeIndicators = Object.values(apneaIndicators).filter(Boolean).length;
    
    // Update Task-Apnea score (0-100)
    this.state.taskApneaScore = (activeIndicators / 4) * 100;
    
    // Trigger alert if threshold exceeded
    if (this.state.taskApneaScore > 70 && !this.state.somaticGroundingActive) {
      this.triggerSomaticGrounding();
    }
    
    this.emit('taskApneaUpdate', {
      score: this.state.taskApneaScore,
      indicators: apneaIndicators
    });
  }

  /**
   * Get adaptive thresholds based on user baseline
   */
  getAdaptiveThreshold() {
    if (this.config.thresholds === 'fixed') {
      return {
        cognitiveLoad: 0.7,
        hrv: 50,
        respiration: 12,
        eegBeta: 20
      };
    }
    
    // Adaptive thresholds based on baseline
    const baseline = this.state.biometricBaseline || {};
    
    return {
      cognitiveLoad: (baseline.cognitiveLoad || 0.5) * 1.4,
      hrv: (baseline.hrv || 70) * 0.7,
      respiration: (baseline.respiration || 16) * 0.75,
      eegBeta: (baseline.eegBeta || 15) * 1.3
    };
  }

  /**
   * Trigger somatic grounding protocol
   */
  triggerSomaticGrounding() {
    console.log('[Sentinel] Task-Apnea detected - Triggering somatic grounding');
    
    this.state.somaticGroundingActive = true;
    
    this.emit('taskApnea', {
      severity: this.state.taskApneaScore,
      timestamp: new Date(),
      metrics: this.metrics
    });
    
    // Auto-deactivate after intervention period
    setTimeout(() => {
      this.state.somaticGroundingActive = false;
    }, 300000); // 5 minutes
  }

  /**
   * Load user's biometric baseline
   */
  async loadBaseline() {
    // In production: load from secure database
    // For now, use default baseline
    this.state.biometricBaseline = {
      cognitiveLoad: 0.5,
      hrv: 70,
      respiration: 16,
      eegAlpha: 10,
      eegBeta: 15,
      eegTheta: 8
    };
  }

  /**
   * Get current system state
   */
  getState() {
    return {
      ...this.state,
      metrics: this.metrics
    };
  }

  /**
   * Stop monitoring
   */
  stop() {
    this.state.isMonitoring = false;
    this.emit('stopped');
    console.log('[Sentinel] Monitoring stopped');
  }
}

module.exports = { Sentinel };
