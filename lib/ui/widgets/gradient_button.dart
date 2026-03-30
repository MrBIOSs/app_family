import 'package:app_family/utils/extensions/context_extension.dart';
import 'package:flutter/material.dart';

import '../constants/constants.dart';

class GradientButton extends StatelessWidget {
  const GradientButton({
    super.key,
    required this.width,
    required this.onTap,
    required this.label,
    this.height = 50,
    this.gradientColors = AppColors.gradientButton,
  });

  final double width;
  final double height;
  final List<Color> gradientColors;
  final VoidCallback onTap;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: .circular(50),
        gradient: LinearGradient(
          begin: .topLeft,
          end: .bottomRight,
          colors: gradientColors,
        ),
      ),
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: .circular(50)),
          padding: .zero,
        ),
        child: Text(
          label,
          style: context.textTheme.bodyLarge?.copyWith(color: Colors.white),
        ),
      ),
    );
  }
}
