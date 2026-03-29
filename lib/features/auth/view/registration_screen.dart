import 'package:flutter/material.dart';

import '../../../ui/widgets/widgets.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: GradientBackground(
        child: Center(child: Text('Экран Регистрации', style: TextStyle(fontSize: 24))),
      ),
    );
  }
}