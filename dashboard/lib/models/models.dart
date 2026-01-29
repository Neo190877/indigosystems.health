/// User model for IndigoSystems.health
class UserModel {
  final String uid;
  final String email;
  final String role; // 'Architect' or 'Partner'
  final String displayName;
  final Map<String, dynamic>? config;

  UserModel({
    required this.uid,
    required this.email,
    required this.role,
    required this.displayName,
    this.config,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      uid: json['uid'] as String,
      email: json['email'] as String,
      role: json['role'] as String,
      displayName: json['displayName'] as String,
      config: json['config'] as Map<String, dynamic>?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'uid': uid,
      'email': email,
      'role': role,
      'displayName': displayName,
      'config': config,
    };
  }
}

/// Biometric data model
class BiometricData {
  final DateTime timestamp;
  final EEGData? eeg;
  final double? hrv;
  final RespirationData? respiration;

  BiometricData({
    required this.timestamp,
    this.eeg,
    this.hrv,
    this.respiration,
  });

  factory BiometricData.fromJson(Map<String, dynamic> json) {
    return BiometricData(
      timestamp: DateTime.parse(json['timestamp'] as String),
      eeg: json['eeg'] != null ? EEGData.fromJson(json['eeg']) : null,
      hrv: json['hrv'] as double?,
      respiration: json['respiration'] != null 
          ? RespirationData.fromJson(json['respiration']) 
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'timestamp': timestamp.toIso8601String(),
      'eeg': eeg?.toJson(),
      'hrv': hrv,
      'respiration': respiration?.toJson(),
    };
  }
}

/// EEG data model
class EEGData {
  final double alpha;
  final double beta;
  final double theta;

  EEGData({
    required this.alpha,
    required this.beta,
    required this.theta,
  });

  factory EEGData.fromJson(Map<String, dynamic> json) {
    return EEGData(
      alpha: (json['alpha'] as num).toDouble(),
      beta: (json['beta'] as num).toDouble(),
      theta: (json['theta'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'alpha': alpha,
      'beta': beta,
      'theta': theta,
    };
  }
}

/// Respiration data model
class RespirationData {
  final double rate;

  RespirationData({required this.rate});

  factory RespirationData.fromJson(Map<String, dynamic> json) {
    return RespirationData(
      rate: (json['rate'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {'rate': rate};
  }
}

/// Sentinel state model
class SentinelState {
  final bool isMonitoring;
  final DateTime? lastUpdate;
  final double taskApneaScore;
  final bool somaticGroundingActive;
  final MetricsData metrics;

  SentinelState({
    required this.isMonitoring,
    this.lastUpdate,
    required this.taskApneaScore,
    required this.somaticGroundingActive,
    required this.metrics,
  });

  factory SentinelState.fromJson(Map<String, dynamic> json) {
    return SentinelState(
      isMonitoring: json['isMonitoring'] as bool,
      lastUpdate: json['lastUpdate'] != null 
          ? DateTime.parse(json['lastUpdate'] as String) 
          : null,
      taskApneaScore: (json['taskApneaScore'] as num).toDouble(),
      somaticGroundingActive: json['somaticGroundingActive'] as bool,
      metrics: MetricsData.fromJson(json['metrics'] as Map<String, dynamic>),
    );
  }
}

/// Metrics data model
class MetricsData {
  final double eegAlpha;
  final double eegBeta;
  final double eegTheta;
  final double heartRateVariability;
  final double respirationRate;
  final double cognitiveLoad;

  MetricsData({
    required this.eegAlpha,
    required this.eegBeta,
    required this.eegTheta,
    required this.heartRateVariability,
    required this.respirationRate,
    required this.cognitiveLoad,
  });

  factory MetricsData.fromJson(Map<String, dynamic> json) {
    return MetricsData(
      eegAlpha: (json['eegAlpha'] as num).toDouble(),
      eegBeta: (json['eegBeta'] as num).toDouble(),
      eegTheta: (json['eegTheta'] as num).toDouble(),
      heartRateVariability: (json['heartRateVariability'] as num).toDouble(),
      respirationRate: (json['respirationRate'] as num).toDouble(),
      cognitiveLoad: (json['cognitiveLoad'] as num).toDouble(),
    );
  }
}

/// Task-Apnea event model
class TaskApneaEvent {
  final String id;
  final String userId;
  final DateTime timestamp;
  final double severity;
  final Map<String, bool> indicators;

  TaskApneaEvent({
    required this.id,
    required this.userId,
    required this.timestamp,
    required this.severity,
    required this.indicators,
  });

  factory TaskApneaEvent.fromJson(Map<String, dynamic> json) {
    return TaskApneaEvent(
      id: json['id'] as String,
      userId: json['userId'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      severity: (json['data']['severity'] as num).toDouble(),
      indicators: Map<String, bool>.from(
        json['data']['indicators'] as Map<String, dynamic>,
      ),
    );
  }
}
