import 'package:flutter/material.dart';

/// Centered message with an animation or an icon above it.
class EmptyView extends StatelessWidget {
  const EmptyView({super.key, this.message, this.icon, this.lottie});

  final String? message;
  final IconData? icon;

  /// Any widget works here, such as a Lottie animation.
  final Widget? lottie;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (lottie != null)
                lottie!
              else if (icon != null)
                Icon(icon, size: 64, color: theme.colorScheme.outline),
              const SizedBox(height: 16),
              Text(
                message ?? '',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyLarge,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
