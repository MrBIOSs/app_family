import 'package:app_family/repositories/auth_repository.dart';
import 'package:flutter/material.dart';

import 'features/auth/view/auth_screen.dart';
import 'features/profile/view/profile_screen.dart';
import 'ui/theme/theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final authRepo = AuthRepository();
  await authRepo.init();

  final bool isLoggedIn = authRepo.currentUserEmail != null;

  runApp(FamilyApp(initialScreen: isLoggedIn ? const ProfileScreen() : const AuthScreen()));
}

class FamilyApp extends StatelessWidget {
  const FamilyApp({super.key, required this.initialScreen});
  final Widget initialScreen;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App Family',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: initialScreen,
    );
  }
}
