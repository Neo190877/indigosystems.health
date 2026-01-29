import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'dart:async';

import '../services/auth_service.dart';
import '../services/sentinel_service.dart';
import '../widgets/task_apnea_gauge.dart';

class HiveDashboardScreen extends StatefulWidget {
  const HiveDashboardScreen({Key? key}) : super(key: key);

  @override
  State<HiveDashboardScreen> createState() => _HiveDashboardScreenState();
}

class _HiveDashboardScreenState extends State<HiveDashboardScreen> {
  Timer? _updateTimer;
  final String _primaryUserId = 'p0001'; // Partner monitors p0001 (Architect)

  @override
  void initState() {
    super.initState();
    _initializeMonitoring();
    
    // Simulate updates
    _updateTimer = Timer.periodic(const Duration(seconds: 2), (_) {
      final sentinelService = Provider.of<SentinelService>(context, listen: false);
      sentinelService.simulateUpdates();
    });
  }

  @override
  void dispose() {
    _updateTimer?.cancel();
    super.dispose();
  }

  Future<void> _initializeMonitoring() async {
    final sentinelService = Provider.of<SentinelService>(context, listen: false);
    await sentinelService.startMonitoring(_primaryUserId);
  }

  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<AuthService>(context);
    final sentinelService = Provider.of<SentinelService>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('The Hive - Caregiver Dashboard'),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            tooltip: authService.currentUser?.email ?? 'User',
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Sign Out',
            onPressed: () async {
              await authService.signOut();
              if (mounted) {
                Navigator.of(context).pushReplacementNamed('/login');
              }
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Text(
              'Welcome, ${authService.currentUser?.displayName ?? 'Partner'}',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const Text(
              '🐝 "Invisible Care" - Supporting without overwhelming',
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),
            const SizedBox(height: 32),

            // Monitoring Status
            Card(
              color: const Color(0xFF1A1A2E),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.remove_red_eye, size: 32, color: Colors.amber),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Monitoring: p0001 (Architect)',
                                style: Theme.of(context).textTheme.titleLarge,
                              ),
                              Text(
                                sentinelService.isMonitoring
                                    ? 'Active monitoring'
                                    : 'Inactive',
                                style: TextStyle(
                                  color: sentinelService.isMonitoring
                                      ? Colors.green
                                      : Colors.orange,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Task-Apnea Status
            if (sentinelService.state != null) ...[
              Center(
                child: TaskApneaGauge(
                  score: sentinelService.state!.taskApneaScore,
                  isGroundingActive: sentinelService.state!.somaticGroundingActive,
                ),
              ),
              const SizedBox(height: 32),

              // Alert status
              if (sentinelService.state!.taskApneaScore > 70)
                Card(
                  color: Colors.red.shade900.withOpacity(0.3),
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Row(
                      children: [
                        const Icon(Icons.warning, color: Colors.red, size: 40),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'High Task-Apnea Detected',
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  color: Colors.red,
                                ),
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                'The Architect may benefit from a gentle check-in or grounding reminder.',
                                style: TextStyle(color: Colors.white70),
                              ),
                            ],
                          ),
                        ),
                        ElevatedButton.icon(
                          onPressed: () {
                            // Send gentle notification
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Gentle notification sent'),
                                backgroundColor: Colors.green,
                              ),
                            );
                          },
                          icon: const Icon(Icons.send),
                          label: const Text('Send Gentle Prompt'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.amber,
                            foregroundColor: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              else
                Card(
                  color: Colors.green.shade900.withOpacity(0.3),
                  child: Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Row(
                      children: [
                        const Icon(Icons.check_circle, color: Colors.green, size: 40),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'All Systems Nominal',
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  color: Colors.green,
                                ),
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                'The Architect is within healthy ranges. No action needed.',
                                style: TextStyle(color: Colors.white70),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              const SizedBox(height: 32),

              // Privacy notice
              Card(
                color: Theme.of(context).cardColor.withOpacity(0.5),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    children: [
                      const Icon(Icons.privacy_tip, color: Colors.blue),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Privacy & Boundaries',
                              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'You see only high-level alerts, not detailed biometric data. '
                              'This respects autonomy while enabling supportive care.',
                              style: TextStyle(fontSize: 12, color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ] else ...[
              const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 16),
                    Text('Connecting to monitoring...'),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
