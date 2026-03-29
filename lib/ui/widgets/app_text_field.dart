import 'package:app_family/utils/extensions/context_extension.dart';
import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.label,
    this.controller,
    this.validator,
    this.keyboardType = .text,
  });

  final TextEditingController? controller;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final String label;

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
            decoration: InputDecoration(
              isDense: true,
              label: Text(label),
              labelStyle: context.textTheme.bodyLarge?.copyWith(color: Colors.grey.shade400),
              contentPadding: const .only(top: 8),
              border: const UnderlineInputBorder(
                borderSide: BorderSide(color: AppColors.inputTextField),
              ),
              enabledBorder: const UnderlineInputBorder(
                borderSide: BorderSide(color: AppColors.inputTextField),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
