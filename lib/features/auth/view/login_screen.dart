import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../repositories/auth_repository.dart';
import '../../../ui/constants/constants.dart';
import '../../../ui/widgets/widgets.dart';
import '../../../utils/extensions/context_extension.dart';
import '../../profile/view/profile_screen.dart';

enum LoginStep { email, otp }

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _authRepository = AuthRepository();
  final _emailController = TextEditingController();
  final _otpController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  LoginStep _currentStep = LoginStep.email;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: GradientBackground(
        colors: AppColors.secondaryBackground,
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                physics: const ClampingScrollPhysics(),
                padding: const .symmetric(horizontal: 16),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight: constraints.maxHeight,
                  ),
                  child: IntrinsicHeight(
                    child: Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          const SizedBox(height: 24),
                          SvgPicture.asset(AppImages.deliteSvg, height: 47),
                          const Spacer(flex: 2),
                          if (_currentStep == LoginStep.otp)...[
                            RichText(
                              textAlign: .center,
                              text: TextSpan(
                                style: context.textTheme.bodyLarge,
                                children: [
                                  const TextSpan(text: 'Мы отправили код на '),
                                  TextSpan(
                                    text: _emailController.text.trim(),
                                    style: const TextStyle(color: AppColors.primaryColor, fontWeight: .bold),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 24),
                          ],
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 300),
                            child: _currentStep == LoginStep.email
                                ? AppTextField(
                                    key: const ValueKey('email_field'),
                                    controller: _emailController,
                                    keyboardType: .emailAddress,
                                    label: 'Email',
                                    isRequired: true,
                                    validator: (value) {
                                      if (value == null || !value.contains('@')) {
                                        return 'Введите корректный email';
                                      }
                                      if (_authRepository.verifiedUserEmail != value.trim().toLowerCase()) {
                                        return 'Пользователь не найден';
                                      }

                                      return null;
                                    },
                                  )
                                : AppTextField(
                                    key: const ValueKey('otp_field'),
                                    controller: _otpController,
                                    keyboardType: .number,
                                    label: 'Укажите код из письма',
                                    validator: (value) {
                                      return (value?.length ?? 0) < 4 ? 'Код слишком короткий' : null;
                                    },
                                  ),
                          ),
                          const Spacer(flex: 3),
                          GradientButton(width: 136, label: 'Продолжить', onTap: _onContinue),
                          if (_currentStep == LoginStep.otp)...[
                            const SizedBox(height: 16),
                            TextButton(
                              onPressed: () => setState(() {
                                _currentStep = LoginStep.email;
                              }),
                              child: Text(
                                'Назад',
                                style: context.textTheme.bodyLarge?.copyWith(color: AppColors.textButton),
                              ),
                            ),
                          ],
                          SizedBox(
                              height: _currentStep == LoginStep.email
                                  ? MediaQuery.of(context).viewInsets.bottom + 60
                                  : MediaQuery.of(context).viewInsets.bottom + 20
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  void _onContinue() {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      if (_currentStep == LoginStep.email) {
        _handleEmailStep();
      } else {
        _handleOtpStep();
      }
    });
  }

  void _handleEmailStep() {
    _authRepository.generateOtp();
    _currentStep = LoginStep.otp;
  }

  Future<void> _handleOtpStep() async {
    var isVerified = await _authRepository.verifyOtp(_otpController.text);

    if (mounted == false) return;
    if (!isVerified) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Неверный код. Попробуйте еще раз')),
      );
      return;
    }

    print('Вход с кодом: ${_otpController.text}');
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const ProfileScreen()),
          (route) => false,
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    _otpController.dispose();
    super.dispose();
  }
}
