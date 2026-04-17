import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/providers/auth_provider.dart';
import 'features/auth/screens/login_screen.dart';
import 'main_wrapper.dart';

class SCMSApp extends ConsumerWidget {
  const SCMSApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);

    return ScreenUtilInit(
      designSize: const Size(390, 844), // iPhone 13/14 size
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          title: 'SCMS Secure',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          home: authState.isAuthenticated ? const MainWrapper() : const LoginScreen(),
        );
      },
    );
  }
}
