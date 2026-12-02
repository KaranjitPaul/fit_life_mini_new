import 'package:fit_life_mini_new/models/onboarding_model.dart';
import 'package:flutter/material.dart';

class OnboardingCard extends StatelessWidget {
  const OnboardingCard({super.key, required this.model});
  final OnboardingModel model;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: EdgeInsetsGeometry.all(32),
      child: Column(
        mainAxisAlignment: .center,
        children: [
          Container(
            height: 220,
            width: 220,
            decoration: BoxDecoration(
              color: colors.primaryContainer,
              borderRadius: BorderRadius.circular(40),
            ),
            child: Icon(
              model.icon,
              color: colors.onPrimaryContainer,
              size: 120,
            ),
          ),
          SizedBox(height: 48),
          Text(
            model.title,
            textAlign: .center,
            style: textTheme.headlineMedium?.copyWith(fontWeight: .bold),
          ),
          SizedBox(height: 8),
          Text(
            model.subtitle,
            textAlign: .center,
            style: textTheme.bodyLarge?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
