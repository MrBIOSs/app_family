import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../ui/constants/app_images.dart';
import '../../../../utils/extensions/context_extension.dart';

class InfoBlockStep extends StatelessWidget {
  const InfoBlockStep({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: .min,
      children: [
        Text(
          'Заголовок',
          style: context.textTheme.titleSmall,
          textAlign: .center,
        ),
        const SizedBox(height: 30),
        Text(
          'Текст',
          style: context.textTheme.titleSmall,
          textAlign: .center,
        ),
        const SizedBox(height: 30),
        Container(
          height: 390,
          width: .infinity,
          decoration: BoxDecoration(
            color: const Color(0x9CADADAD),
            borderRadius: .circular(38),
          ),
          child: Center(
            child: SvgPicture.asset(AppImages.imageSvg, height: 170),
          ),
        ),
      ],
    );
  }
}