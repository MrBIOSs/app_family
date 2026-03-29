import 'package:flutter/material.dart';

import '../../../repositories/auth_repository.dart';
import '../../../ui/widgets/gradient_background.dart';
import '../../../utils/extensions/context_extension.dart';
import '../../auth/view/auth_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final authRepo = AuthRepository();
    final email = authRepo.currentUserEmail ?? 'Email не найден';

    return Scaffold(
      body: GradientBackground(
        child: SafeArea(
          child: Padding(
            padding: const .symmetric(horizontal: 16),
            child: Column(
              children: [
                const SizedBox(height: 40),
                Text(
                  'Профиль',
                  style: context.textTheme.displayMedium,
                ),
                const Spacer(),
                Container(
                  width: .infinity,
                  padding: const .all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: .circular(24),
                  ),
                  child: Column(
                    children: [
                      Text(
                        'Ваш аккаунт',
                        style: context.textTheme.bodyLarge?.copyWith(
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        email,
                        style: context.textTheme.bodyLarge?.copyWith(
                          fontWeight: .bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(flex: 2),
                TextButton(
                  onPressed: () => _onLogout(context),
                  child: Text(
                    'Выйти из аккаунта',
                    style: context.textTheme.bodyLarge?.copyWith(
                      color: Colors.redAccent,
                      fontWeight: .w600,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _onLogout(BuildContext context) async {
    print('--- Нажали кнопку Выйти ---');
    try {
      await AuthRepository().logout();
      print('--- Данные из SharedPreferences удалены ---');

      if (!context.mounted) {
        print('--- Ошибка: Context больше не валиден ---');
        return;
      }

      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (context) => const AuthScreen()),
            (route) => false,
      );
      print('--- Навигация вызвана ---');
    } catch (e) {
      print('--- ОШИБКА ПРИ ВЫХОДЕ: $e ---');
    }
  }

  // void _onLogout(BuildContext context) async {
  //   await AuthRepository().logout();
  //   if (context.mounted) {
  //     Navigator.of(context).pushAndRemoveUntil(
  //       MaterialPageRoute(builder: (context) => const AuthScreen()),
  //           (route) => false,
  //     );
  //   }
  // }
}
