import 'package:flutter/foundation.dart';
import 'dart:convert';
// import 'package:http/http.dart' as http;

import '../models/models.dart';

/// Sentinel service for communicating with backend
class SentinelService with ChangeNotifier {
  SentinelState? _state;
  List<TaskApneaEvent> _events = [];
  bool _isMonitoring = false;

  SentinelState? get state => _state;
  List<TaskApneaEvent> get events => _events;
  bool get isMonitoring => _isMonitoring;

  final String _baseUrl = 'http://localhost:3000/api';

  /// Start monitoring
  Future<bool> startMonitoring(String userId, {Map<String, dynamic>? config}) async {
    try {
      // Mock implementation
      // Replace with actual HTTP call:
      // final response = await http.post(
      //   Uri.parse('$_baseUrl/sentinel/start'),
      //   headers: {
      //     'Content-Type': 'application/json',
      //     'Authorization': 'Bearer $token',
      //   },
      //   body: jsonEncode({
      //     'userId': userId,
      //     'config': config ?? {},
      //   }),
      // );

      _isMonitoring = true;
      _state = SentinelState(
        isMonitoring: true,
        lastUpdate: DateTime.now(),
        taskApneaScore: 0,
        somaticGroundingActive: false,
        metrics: MetricsData(
          eegAlpha: 10,
          eegBeta: 15,
          eegTheta: 8,
          heartRateVariability: 65,
          respirationRate: 14,
          cognitiveLoad: 0.5,
        ),
      );

      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('Start monitoring error: $e');
      return false;
    }
  }

  /// Stop monitoring
  Future<bool> stopMonitoring(String userId) async {
    try {
      // Mock implementation
      _isMonitoring = false;
      notifyListeners();
      return true;
    } catch (e) {
      debugPrint('Stop monitoring error: $e');
      return false;
    }
  }

  /// Get current state
  Future<void> fetchState(String userId) async {
    try {
      // Mock implementation
      // Replace with actual HTTP call
      notifyListeners();
    } catch (e) {
      debugPrint('Fetch state error: $e');
    }
  }

  /// Submit biometric data
  Future<bool> submitBiometricData(String userId, BiometricData data) async {
    try {
      // Mock implementation
      // Replace with actual HTTP call
      return true;
    } catch (e) {
      debugPrint('Submit data error: $e');
      return false;
    }
  }

  /// Fetch event history
  Future<void> fetchEvents(String userId, {int limit = 100}) async {
    try {
      // Mock implementation
      // Replace with actual HTTP call
      _events = [];
      notifyListeners();
    } catch (e) {
      debugPrint('Fetch events error: $e');
    }
  }

  /// Simulate real-time updates (for development)
  void simulateUpdates() {
    if (!_isMonitoring || _state == null) return;

    // Simulate changing metrics
    _state = SentinelState(
      isMonitoring: true,
      lastUpdate: DateTime.now(),
      taskApneaScore: (_state!.taskApneaScore + 5) % 100,
      somaticGroundingActive: _state!.taskApneaScore > 70,
      metrics: MetricsData(
        eegAlpha: 10 + (DateTime.now().second % 5),
        eegBeta: 15 + (DateTime.now().second % 10),
        eegTheta: 8 + (DateTime.now().second % 3),
        heartRateVariability: 65 - (DateTime.now().second % 20),
        respirationRate: 14 + (DateTime.now().second % 4),
        cognitiveLoad: 0.5 + (DateTime.now().second % 5) / 10,
      ),
    );

    notifyListeners();
  }
}
