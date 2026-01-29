import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import 'dart:async';

import '../services/auth_service.dart';
import '../services/sentinel_service.dart';
import '../widgets/metric_card.dart';
import '../widgets/task_apnea_gauge.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  Timer? _updateTimer;

  @override
  void initState() {
    super.initState();
    _initializeMonitoring();
    
    // Start simulation updates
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
    final authService = Provider.of<AuthService>(context, listen: false);
    final sentinelService = Provider.of<SentinelService>(context, listen: false);
    
    if (authService.currentUser != null) {
      await sentinelService.startMonitoring(authService.currentUser!.uid);
    }
  }

  @override
  Widget build(BuildContext context) {
    final authService = Provider.of<AuthService>(context);
    final sentinelService = Provider.of<SentinelService>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('IndigoSystems Dashboard'),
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
              'Welcome, ${authService.currentUser?.displayName ?? 'User'}',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            Text(
              'Role: ${authService.currentUser?.role ?? 'Unknown'}',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 32),

            // Task-Apnea Status
            if (sentinelService.state != null) ...[
              Center(
                child: TaskApneaGauge(
                  score: sentinelService.state!.taskApneaScore,
                  isGroundingActive: sentinelService.state!.somaticGroundingActive,
                ),
              ),
              const SizedBox(height: 32),

              // Metrics Grid
              LayoutBuilder(
                builder: (context, constraints) {
                  final crossAxisCount = constraints.maxWidth > 1200 ? 4 : 
                                         constraints.maxWidth > 800 ? 3 : 2;
                  
                  return GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: crossAxisCount,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 1.5,
                    children: [
                      MetricCard(
                        title: 'Cognitive Load',
                        value: (sentinelService.state!.metrics.cognitiveLoad * 100).toStringAsFixed(0),
                        unit: '%',
                        icon: Icons.psychology,
                        color: _getLoadColor(sentinelService.state!.metrics.cognitiveLoad),
                      ),
                      MetricCard(
                        title: 'HRV',
                        value: sentinelService.state!.metrics.heartRateVariability.toStringAsFixed(0),
                        unit: 'ms',
                        icon: Icons.favorite,
                        color: Colors.red,
                      ),
                      MetricCard(
                        title: 'Respiration',
                        value: sentinelService.state!.metrics.respirationRate.toStringAsFixed(0),
                        unit: 'bpm',
                        icon: Icons.air,
                        color: Colors.blue,
                      ),
                      MetricCard(
                        title: 'EEG Beta',
                        value: sentinelService.state!.metrics.eegBeta.toStringAsFixed(1),
                        unit: 'μV',
                        icon: Icons.waves,
                        color: Colors.purple,
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 32),

              // Status indicator
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Row(
                    children: [
                      Icon(
                        sentinelService.isMonitoring
                            ? Icons.check_circle
                            : Icons.error,
                        color: sentinelService.isMonitoring
                            ? Colors.green
                            : Colors.orange,
                        size: 32,
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              sentinelService.isMonitoring
                                  ? 'Sentinel Monitoring Active'
                                  : 'Monitoring Inactive',
                              style: Theme.of(context).textTheme.titleMedium,
                            ),
                            Text(
                              sentinelService.state!.lastUpdate != null
                                  ? 'Last update: ${_formatTime(sentinelService.state!.lastUpdate!)}'
                                  : 'No data',
                              style: const TextStyle(color: Colors.grey),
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
                    Text('Initializing monitoring...'),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Color _getLoadColor(double load) {
    if (load < 0.5) return Colors.green;
    if (load < 0.7) return Colors.orange;
    return Colors.red;
  }

  String _formatTime(DateTime time) {
    final now = DateTime.now();
    final diff = now.difference(time);
    
    if (diff.inSeconds < 60) return '${diff.inSeconds}s ago';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    return '${diff.inHours}h ago';
  }
}
