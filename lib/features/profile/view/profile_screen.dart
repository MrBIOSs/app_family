import 'dart:io';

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
    final email = authRepo.verifiedUserEmail ?? 'Email не найден';
    final name = authRepo.userName ?? 'Нет имени';
    final gender = authRepo.gender ?? 'Нет пола';
    final birthDate = authRepo.birthDate ?? 'Нет даты';
    final imagePath = authRepo.userPhotoPath;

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
                    spacing: 4,
                    children: [
                      CircleAvatar(
                        radius: 50,
                        child: imagePath != null
                            ? ClipRRect(
                          clipBehavior: .hardEdge,
                          borderRadius: .circular(50),
                          child: Image.file(File(imagePath), fit: .cover),
                        )
                            : const Icon(Icons.person, size: 50),
                      ),
                      _label('Почта:', context),
                      _value(email, context),

                      _label('Имя:', context),
                      _value(name, context),

                      _label('Пол:', context),
                      _value(gender, context),

                      _label('Дата рождения:', context),
                      _value(birthDate.toString(), context),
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

  Widget _label(String label, BuildContext context) {
    return Text(
      label,
      style: context.textTheme.bodyLarge?.copyWith(
        color: Colors.grey,
        fontSize: 14,
      ),
    );
  }
  Widget _value(String value, BuildContext context) {
    return Text(
      value,
      style: context.textTheme.bodyLarge?.copyWith(
        fontWeight: .bold,
      ),
    );
  }

  void _onLogout(BuildContext context) async {
    await AuthRepository().logout();
    if (!context.mounted) return;

    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const AuthScreen()),
          (route) => false,
    );
  }
}
