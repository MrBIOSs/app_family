import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../ui/constants/constants.dart';
import '../../../ui/widgets/widgets.dart';
import '../../../utils/extensions/context_extension.dart';
import 'login_screen.dart';
import 'registration_screen.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientBackground(
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              children: [
                const SizedBox(height: 24),
                SvgPicture.asset(AppImages.deliteSvg),
                const Spacer(flex: 2),
                Text(
                  'Это ваше пространство для двоих',
                  style: context.textTheme.displayMedium,
                  textAlign: .center,
                ),
                const SizedBox(height: 16),
                Text(
                  'Спокойно. Шаг за шагом. 5 минут в день',
                  style: context.textTheme.bodyLarge,
                ),
                const Spacer(flex: 3),
                GradientButton(
                  width: 174,
                  label: 'Регистрация',
                  onTap: (){
                    Navigator.of(context).push(
                      MaterialPageRoute(builder: (context) => const RegisterScreen()),
                    );
                  },
                ),
                const SizedBox(height: 16),
                SizedBox(
                  height: 50,
                  width: 174,
                  child: FilledButton(
                    onPressed: (){
                      Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => const LoginScreen()),
                      );
                    },
                    child: Text(
                      'Войти',
                      style: context.textTheme.bodyLarge,
                    ),
                  ),
                ),
                const SizedBox(height: 80)
              ],
            ),
          ),
        ),
      ),
    );
  }
}
