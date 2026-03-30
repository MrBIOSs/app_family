import 'package:app_family/features/auth/view/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../ui/constants/constants.dart';
import '../../../ui/widgets/widgets.dart';
import '../../../utils/extensions/context_extension.dart';
import '../../profile/view/partner_screen.dart';

enum RegisterStep { infoBlock, videoIntro, personalInfo, otpVerification, addPhoto }

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _personalInfoKey = GlobalKey<PersonalInfoStepState>();
  final _otpKey = GlobalKey<OtpRegistrationStepState>();
  final _addPhotoKey = GlobalKey<AddPhotoStepState>();
  RegisterStep _currentStep = RegisterStep.infoBlock;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: GradientBackground(
        colors: _getColorsBackground(),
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
                      child: Column(
                        children: [
                          const SizedBox(height: 24),
                          SvgPicture.asset(AppImages.deliteSvg, height: 47),
                          const Spacer(),
                                        
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 300),
                            child: _buildStepContent(),
                          ),
                                        
                          const Spacer(flex: 3),
                          GradientButton(
                            width: 136,
                            label: 'Продолжить',
                            onTap: _onContinue,
                          ),
                          const SizedBox(height: 16),
                          TextButton(
                            onPressed: _onBack,
                            child: Text(
                              'Назад',
                              style: context.textTheme.bodyLarge?.copyWith(
                                color: AppColors.textButton,
                              ),
                            ),
                          ),
                          SizedBox(height: MediaQuery.of(context).viewInsets.bottom + 20),
                        ],
                      ),
                    ),
                  ),
                );
              }
          ),
        ),
      ),
    );
  }

  List<Color> _getColorsBackground() {
    switch (_currentStep) {
      case RegisterStep.infoBlock:
      case RegisterStep.videoIntro:
        return AppColors.primaryBackground;
      case RegisterStep.personalInfo:
      case RegisterStep.otpVerification:
        return AppColors.secondaryBackground;
      case RegisterStep.addPhoto:
        return AppColors.tertiaryBackground;
    }
  }

  Widget _buildStepContent() {
    switch (_currentStep) {
      case RegisterStep.infoBlock:
        return const InfoBlockStep(key: ValueKey('infoBlock'));
      case RegisterStep.videoIntro:
        return const VideoIntroStep(key: ValueKey('videoIntro'));
      case RegisterStep.personalInfo:
        return PersonalInfoStep(
          key: _personalInfoKey,
          onComplete: () {
            setState(() => _currentStep = RegisterStep.otpVerification);
          },
        );
      case RegisterStep.otpVerification:
        return OtpRegistrationStep(
          key: _otpKey,
          onVerified: () {
            setState(() => _currentStep = RegisterStep.addPhoto);
          },
        );
      case RegisterStep.addPhoto:
        return AddPhotoStep(
          key: _addPhotoKey,
          onComplete: () {
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (context) => const PartnerScreen()),
                  (route) => false,
            );
          },
        );
    }
  }

  void _onContinue() {
    switch (_currentStep) {
      case RegisterStep.infoBlock:
        setState(() => _currentStep = RegisterStep.videoIntro);
        break;
      case RegisterStep.videoIntro:
        setState(() => _currentStep = RegisterStep.personalInfo);
        break;
      case RegisterStep.personalInfo:
        _personalInfoKey.currentState?.submitForm();
        break;
      case RegisterStep.otpVerification:
        _otpKey.currentState?.verifyCode();
        break;
      case RegisterStep.addPhoto:
        _addPhotoKey.currentState?.submitPhoto();
        break;
    }
  }

  void _onBack() {
    switch (_currentStep) {
      case RegisterStep.infoBlock:
        Navigator.of(context).pop();
        break;
      case RegisterStep.videoIntro:
        setState(() => _currentStep = RegisterStep.infoBlock);
        break;
      case RegisterStep.personalInfo:
        setState(() => _currentStep = RegisterStep.videoIntro);
        break;
      case RegisterStep.otpVerification:
        setState(() => _currentStep = RegisterStep.personalInfo);
        break;
      case RegisterStep.addPhoto:
        setState(() => _currentStep = RegisterStep.personalInfo);
        break;
    }
  }
}