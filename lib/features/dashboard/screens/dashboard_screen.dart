import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../auth/providers/auth_provider.dart';
import '../../../core/constants/app_colors.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authProvider).user;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 180,
            floating: false,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(gradient: AppColors.primaryGradient),
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 80, 20, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Hello, ${user?['name'] ?? 'Student'}", 
                        style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                      const Text("Computer Science - Year 3", style: TextStyle(color: Colors.white70)),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildGPAStats(user?['gpa'] ?? '0.00'),
                  const SizedBox(height: 24),
                  const Text("Quick Actions", 
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  _buildGridActions(),
                  const SizedBox(height: 24),
                  const Text("Today's Classes", 
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  _buildTimetablePreview(),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildGPAStats(String gpa) {
    return Card(
      elevation: 4,
      shadowColor: Colors.black12,
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: Colors.white,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Cumulative GPA", style: TextStyle(color: Colors.grey)),
                Text(gpa, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: AppColors.primary)),
              ],
            ),
            const Icon(LucideIcons.trendingUp, size: 40, color: AppColors.secondary),
          ],
        ),
      ),
    );
  }

  Widget _buildGridActions() {
    final actions = [
      {'icon': LucideIcons.calendar, 'label': 'Timetable', 'color': Colors.blue},
      {'icon': LucideIcons.mapPin, 'label': 'Venues', 'color': Colors.orange},
      {'icon': LucideIcons.fileText, 'label': 'Results', 'color': Colors.purple},
      {'icon': LucideIcons.creditCard, 'label': 'Fees', 'color': Colors.green},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 0.8,
      ),
      itemCount: actions.length,
      itemBuilder: (context, index) => Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: (actions[index]['color'] as Color).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(actions[index]['icon'] as IconData, color: actions[index]['color'] as Color),
          ),
          const SizedBox(height: 8),
          Text(actions[index]['label'] as String, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildTimetablePreview() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: const Row(
        children: [
          Icon(LucideIcons.clock, color: AppColors.primary),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("CS301 - Advanced Algorithms", style: TextStyle(fontWeight: FontWeight.bold)),
                Text("10:00 AM • Lecture Hall B", style: TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
          ),
          Icon(LucideIcons.chevronRight, color: Colors.grey),
        ],
      ),
    );
  }
}
