import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../../core/security/biometric_service.dart';
import '../../../core/api/mock_api.dart';
import '../../../core/constants/app_colors.dart';

class ResultsScreen extends StatefulWidget {
  const ResultsScreen({super.key});

  @override
  State<ResultsScreen> createState() => _ResultsScreenState();
}

class _ResultsScreenState extends State<ResultsScreen> {
  bool _isUnlocked = false;
  bool _isLoading = false;
  List<Map<String, dynamic>> _results = [];
  final _biometric = BiometricService();

  Future<void> _unlockResults() async {
    final success = await _biometric.authenticate(
      reason: 'Confirm your identity to view semester grades',
    );
    if (success) {
      setState(() => _isLoading = true);
      final data = await MockApi.getResults();
      setState(() {
        _results = data;
        _isUnlocked = true;
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Academic Results")),
      body: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                const Text(
                  "Semester 2 - 2023/24",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: ListView.separated(
                    itemCount: _results.isEmpty ? 5 : _results.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      if (!_isUnlocked) {
                        return _buildPlaceholderCard();
                      }
                      final item = _results[index];
                      return _buildResultCard(item);
                    },
                  ),
                ),
              ],
            ),
          ),
          if (!_isUnlocked)
            Positioned.fill(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                child: Container(
                  color: Colors.white.withOpacity(0.4),
                  child: Center(
                    child: Card(
                      margin: const EdgeInsets.all(32),
                      child: Padding(
                        padding: const EdgeInsets.all(24.0),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(LucideIcons.lock, size: 48, color: AppColors.primary),
                            const SizedBox(height: 16),
                            const Text(
                              "Results Locked",
                              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              "Accessing academic performance requires biometric verification.",
                              textAlign: TextAlign.center,
                              style: TextStyle(color: Colors.grey),
                            ),
                            const SizedBox(height: 24),
                            _isLoading 
                              ? const CircularProgressIndicator()
                              : ElevatedButton.icon(
                                  onPressed: _unlockResults,
                                  icon: const Icon(LucideIcons.fingerprint),
                                  label: const Text("UNLOCK WITH BIOMETRICS"),
                                ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildResultCard(Map<String, dynamic> item) {
    return Card(
      child: ListTile(
        title: Text(item['subject'], style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text("Score: ${item['score']}%"),
        trailing: CircleAvatar(
          backgroundColor: AppColors.primary,
          child: Text(item['grade'], style: const TextStyle(color: Colors.white)),
        ),
      ),
    );
  }

  Widget _buildPlaceholderCard() {
    return Card(
      color: Colors.grey.shade100,
      child: const ListTile(
        title: Text("••••••••••••••"),
        subtitle: Text("Score: ••%"),
        trailing: CircleAvatar(backgroundColor: Colors.white24),
      ),
    );
  }
}
