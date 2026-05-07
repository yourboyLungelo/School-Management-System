import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons/lucide_icons.dart';

import 'features/admin/screens/admin_dashboard.dart';
import 'features/admin/screens/admin_management_screen.dart';
import 'features/dashboard/screens/dashboard_screen.dart';
import 'features/lecturer/screens/attendance_tracker_screen.dart';
import 'features/lecturer/screens/grading_portal_screen.dart';
import 'features/lecturer/screens/lecturer_dashboard.dart';
import 'features/profile/screens/profile_screen.dart';
import 'features/results/screens/results_screen.dart';
import 'features/timetable/screens/timetable_screen.dart';
import 'features/auth/providers/auth_provider.dart';
import 'shared/widgets/security_overlay.dart';

class MainWrapper extends ConsumerStatefulWidget {
  const MainWrapper({super.key});

  @override
  ConsumerState<MainWrapper> createState() => _MainWrapperState();
}

class _MainWrapperState extends ConsumerState<MainWrapper> {
  int _currentIndex = 0;

  final List<Widget> _studentScreens = const [
    DashboardScreen(),
    TimetableScreen(),
    ResultsScreen(),
    ProfileScreen(),
  ];

  final List<Widget> _lecturerScreens = const [
    LecturerDashboard(),
    AttendanceTrackerScreen(),
    GradingPortalScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final user = ref.watch(authProvider).user;
    final roleName = user?['role'] as String?;

    if (roleName == 'lecturer') {
      return SecurityOverlay(
        child: Scaffold(
          body: _lecturerScreens[_currentIndex.clamp(0, 2)],
          bottomNavigationBar: _lecturerBottomNav(),
        ),
      );
    }

    if (roleName == 'admin') {
      return SecurityOverlay(
        child: Scaffold(
          body: const AdminDashboard(),
          bottomNavigationBar: _adminBottomNav(),
        ),
      );
    }

    // Default/student
    return SecurityOverlay(
      child: Scaffold(
        body: _studentScreens[_currentIndex],
        bottomNavigationBar: _studentBottomNav(),
      ),
    );
  }

  Widget _studentBottomNav() {
    return BottomNavigationBar(
      currentIndex: _currentIndex,
      onTap: (index) => setState(() => _currentIndex = index),
      type: BottomNavigationBarType.fixed,
      selectedItemColor: Colors.blue.shade900,
      unselectedItemColor: Colors.grey,
      showSelectedLabels: true,
      showUnselectedLabels: true,
      items: const [
        BottomNavigationBarItem(
          icon: Icon(LucideIcons.layoutGrid),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(LucideIcons.calendar),
          label: 'Schedule',
        ),
        BottomNavigationBarItem(
          icon: Icon(LucideIcons.graduationCap),
          label: 'Results',
        ),
        BottomNavigationBarItem(
          icon: Icon(LucideIcons.user),
          label: 'Profile',
        ),
      ],
    );
  }

  Widget _lecturerBottomNav() {
    // Lecturer tabs: Dashboard, Attendance, Grading, Logout
    // Tabs indices: 0..2 show screens; 3 triggers logout.
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      selectedItemColor: Colors.blue.shade900,
      unselectedItemColor: Colors.grey,
      showSelectedLabels: true,
      showUnselectedLabels: true,
      currentIndex: _currentIndex.clamp(0, 2),
      onTap: (index) {
        if (index == 3) {
          ref.read(authProvider.notifier).logout();
          return;
        }
        setState(() => _currentIndex = index);
      },
      items: const [
        BottomNavigationBarItem(
          icon: Icon(LucideIcons.layoutGrid),
          label: 'Dashboard',
        ),
        BottomNavigationBarItem(
          icon: Icon(LucideIcons.qrCode),
          label: 'Attendance',
        ),
        BottomNavigationBarItem(
          icon: Icon(LucideIcons.fileText),
          label: 'Grading',
        ),
        BottomNavigationBarItem(
          icon: Icon(LucideIcons.logOut),
          label: 'Logout',
        ),
      ],
    );
  }

  Widget _adminBottomNav() {
    // Admin tabs: Overview, Management, Alerts, Logout
    // Only Overview wired; others are placeholders until created.
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      selectedItemColor: Colors.blue.shade900,
      unselectedItemColor: Colors.grey,
      showSelectedLabels: true,
      showUnselectedLabels: true,
      currentIndex: _currentIndex.clamp(0, 2),
      onTap: (index) {
        if (index == 3) {
          ref.read(authProvider.notifier).logout();
          return;
        }
        // Wire management screen if available.
        if (index == 1) {
          // For now, switch body by setting index; reuse Scaffold rebuild.
          setState(() => _currentIndex = index);
        } else {
          setState(() => _currentIndex = index);
        }
      },
      items: const [
        BottomNavigationBarItem(
          icon: Icon(LucideIcons.layoutGrid),
          label: 'Overview',
        ),
        BottomNavigationBarItem(
          icon: Icon(LucideIcons.users),
          label: 'Management',
        ),
        BottomNavigationBarItem(
          icon: Icon(LucideIcons.alertTriangle),
          label: 'Alerts',
        ),
        BottomNavigationBarItem(
          icon: Icon(LucideIcons.logOut),
          label: 'Logout',
        ),
      ],
    );
  }
}

