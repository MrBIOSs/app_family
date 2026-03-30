import 'package:app_family/features/profile/view/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../repositories/auth_repository.dart';
import '../../../ui/constants/constants.dart';
import '../../../ui/widgets/widgets.dart';
import '../../../utils/extensions/context_extension.dart';

class PartnerScreen extends StatefulWidget {
  const PartnerScreen({super.key});

  @override
  State<PartnerScreen> createState() => _PartnerScreenState();
}

class _PartnerScreenState extends State<PartnerScreen> {
  final _authRepository = AuthRepository();
  final _partnerCodeController = TextEditingController();
  late String _myPairCode;

  @override
  void initState() {
    super.initState();
    _myPairCode = _authRepository.getPairCode();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GradientBackground(
        colors: AppColors.tertiaryBackground,
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const .symmetric(horizontal: 16),
            child: Column(
              children: [
                const SizedBox(height: 24),
                SvgPicture.asset(AppImages.deliteSvg, height: 47),
                const SizedBox(height: 16),
                Text(
                  'Это приложение работает только для пары',
                  textAlign: .center,
                  style: context.textTheme.bodyLarge,
                ),
                const SizedBox(height: 32),
                BaseCard(
                  child: Column(
                    children: [
                      Text(
                        'Отправь этот код своему партнеру',
                        style: context.textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        _myPairCode,
                        style: context.textTheme.titleLarge?.copyWith(
                          color: AppColors.primaryColor,
                        ),
                      ),
                      const SizedBox(height: 12),
                      TextButton(
                        onPressed: _shareCode,
                        child: const Text(
                          'Отправить код',
                          style: TextStyle(color: AppColors.primaryColor),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                Text('ИЛИ', style: context.textTheme.headlineSmall),
                const SizedBox(height: 24),
                BaseCard(
                  child: Column(
                    children: [
                      Text(
                        'Введите код вашего партнера',
                        style: context.textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 12),
                      TextField(
                        controller: _partnerCodeController,
                        textAlign: .center,
                        keyboardType: .number,
                        decoration: const InputDecoration(
                          hintText: 'Введите код',
                          hintStyle: TextStyle(color: Colors.grey),
                          enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: Colors.black12),
                          ),
                          focusedBorder: UnderlineInputBorder(
                            borderSide: BorderSide(color: AppColors.primaryColor),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      GradientButton(
                        width: 150,
                        height: 34,
                        label: 'Подключить',
                        onTap: () {
                          if (_partnerCodeController.text.length == 8) {
                            Navigator.of(context).pushAndRemoveUntil(
                              MaterialPageRoute(builder: (context) => const ProfileScreen()),
                                  (route) => false,
                            );
                          }
                        },
                      )
                    ],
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

  void _shareCode() {
    final inviteText = 'Хочу быть с тобой в гармонии каждый день. '
        'Скачай приложение «Семья» и введи наш код пары $_myPairCode';

    _authRepository.share(inviteText);
  }

  @override
  void dispose() {
    _partnerCodeController.dispose();
    super.dispose();
  }
}