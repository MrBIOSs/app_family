import 'package:flutter/material.dart';

import '../../utils/extensions/context_extension.dart';
import '../constants/app_colors.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.label,
    this.controller,
    this.validator,
    this.keyboardType = .text,
    this.hintText,
    this.isRequired = false,
  });

  final TextEditingController? controller;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final String label;
  final String? hintText;
  final bool isRequired;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const .all(16),
      decoration: BoxDecoration(color: Colors.white, borderRadius: .circular(16)),
      child: Column(
        crossAxisAlignment: .start,
        mainAxisSize: .min,
        children: [
          TextFormField(
            controller: controller,
            keyboardType: keyboardType,
            validator: validator,
            autovalidateMode: .onUserInteraction,
            style: context.textTheme.bodyLarge?.copyWith(color: AppColors.textButton),
            decoration: InputDecoration(
              isDense: true,
              label: RichText(
                text: TextSpan(
                  text: label,
                  style: context.textTheme.bodyLarge?.copyWith(
                    color: Colors.grey.shade400,
                  ),
                  children: [
                    if (isRequired)
                      const TextSpan(
                        text: '*',
                        style: TextStyle(color: Colors.red),
                      ),
                  ],
                ),
              ),
              helperText: hintText,
              helperStyle: context.textTheme.bodyMedium?.copyWith(
                color: AppColors.hintText,
              ),
              border: const UnderlineInputBorder(
                borderSide: BorderSide(color: AppColors.inputTextField),
              ),
              enabledBorder: const UnderlineInputBorder(
                borderSide: BorderSide(color: AppColors.inputTextField),
              ),
              focusedBorder: const UnderlineInputBorder(
                borderSide: BorderSide(color: AppColors.primaryColor, width: 2),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
