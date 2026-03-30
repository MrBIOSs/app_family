import 'dart:async';

import 'package:flutter/material.dart';

import '../../../../repositories/auth_repository.dart';
import '../../../../ui/constants/app_colors.dart';
import '../../../../ui/widgets/app_text_field.dart';
import '../../../../utils/extensions/context_extension.dart';

class OtpRegistrationStep extends StatefulWidget {
  const OtpRegistrationStep({super.key, required this.onVerified});
  final VoidCallback onVerified;

  @override
  State<OtpRegistrationStep> createState() => OtpRegistrationStepState();
}

class OtpRegistrationStepState extends State<OtpRegistrationStep> {
  final _otpController = TextEditingController();
  final _authRepository = AuthRepository();
  int _secondsRemaining = 59;
  bool _canResend = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
    _authRepository.generateOtp();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        RichText(
          textAlign: .center,
          text: TextSpan(
            style: context.textTheme.bodyLarge,
            children: [
              const TextSpan(text: 'Мы отправили код на '),
              TextSpan(
                text: _authRepository.currentUserEmail,
                style: const TextStyle(color: AppColors.primaryColor, fontWeight: .bold),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        AppTextField(
          controller: _otpController,
          keyboardType: .number,
          label: 'Укажите код из письма',
        ),
        const SizedBox(height: 16),
        if (_canResend == false)
          Text(
            'Отправить код повторно через $_secondsRemaining сек',
            style: const TextStyle(color: Colors.grey),
          )
        else
          TextButton(
            onPressed: () {
              _authRepository.generateOtp();
              _startTimer();
            },
            style: TextButton.styleFrom(
              backgroundColor: AppColors.secondaryButton,
              shape: RoundedRectangleBorder(borderRadius: .circular(50)),
              padding: const .symmetric(horizontal: 11, vertical: 0),
            ),
            child: Text(
              'Отправить код повторно',
              style: context.textTheme.labelLarge,
            ),
          ),
      ],
    );
  }

  void _startTimer() {
    setState(() {
      _secondsRemaining = 59;
      _canResend = false;
    });
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining == 0) {
        setState(() {
          _canResend = true;
          timer.cancel();
        });
      } else {
        setState(() => _secondsRemaining--);
      }
    });
  }

  Future<void> verifyCode() async {
    if (_otpController.text.length < 4) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Код слишком короткий')),
      );
      return;
    }

    var isVerified = await _authRepository.verifyOtp(_otpController.text);

    if (!mounted) return;
    if (!isVerified) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Неверный код!')),
      );
      return;
    }
    widget.onVerified();
  }

  @override
  void dispose() {
    _otpController.dispose();
    _timer?.cancel();
    super.dispose();
  }
}