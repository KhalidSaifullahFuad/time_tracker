import 'package:flutter/material.dart';
import '../app/theme.dart';

class TagPill extends StatelessWidget {
  final String label;
  final Color? backgroundColor;
  final Color? textColor;

  const TagPill({
    super.key,
    required this.label,
    this.backgroundColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Text(
        label,
        style: Theme.of(context)
            .textTheme
            .labelSmall
            ?.copyWith(color: textColor ?? AppColors.text),
      ),
    );
  }
}
