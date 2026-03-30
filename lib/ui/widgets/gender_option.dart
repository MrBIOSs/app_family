import 'package:flutter/material.dart';

class GenderOption extends StatelessWidget {
  const GenderOption({
    super.key,
    required this.onTap,
    required this.isSelected,
    required this.text,
  });

  final VoidCallback onTap;
  final bool isSelected;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          margin: const .all(2),
          decoration: BoxDecoration(
            color: isSelected ? Colors.white : Colors.transparent,
            borderRadius: .circular(20),
          ),
          alignment: .center,
          child: Text(
            text,
            style: TextStyle(
              fontSize: 14,
              fontWeight: isSelected ? .w600 : .w500,
              color: Colors.black,
            ),
          ),
        ),
      ),
    );
  }
}