import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class CustomBadge extends StatelessWidget {
  final String text;
  final Color? backgroundColor;
  final Color? textColor;
  final double fontSize;
  final EdgeInsets padding;

  const CustomBadge({
    super.key,
    required this.text,
    this.backgroundColor,
    this.textColor,
    this.fontSize = 12,
    this.padding = const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
  });

  factory CustomBadge.difficulty(String difficulty) {
    return CustomBadge(
      text: difficulty,
      backgroundColor: AppTheme.getDifficultyColor(difficulty),
      textColor: AppTheme.getDifficultyTextColor(difficulty),
    );
  }

  factory CustomBadge.condition(String condition) {
    return CustomBadge(
      text: condition,
      backgroundColor: AppTheme.getConditionColor(condition),
      textColor: AppTheme.getConditionTextColor(condition),
    );
  }

  factory CustomBadge.secondary(String text) {
    return CustomBadge(
      text: text,
      backgroundColor: AppTheme.secondary,
      textColor: AppTheme.gray700,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor ?? AppTheme.gray100,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: fontSize,
          fontWeight: FontWeight.w500,
          color: textColor ?? AppTheme.gray800,
        ),
      ),
    );
  }
}
