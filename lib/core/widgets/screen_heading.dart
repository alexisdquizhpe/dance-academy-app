import 'package:dance_app/core/themes/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class ScreenHeading extends StatelessWidget {
  const ScreenHeading({
    super.key,
    required this.label,
    required this.subtitle,
    required this.title,
  });

  final String label;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: textTheme.labelSmall?.copyWith(
            color: AppColors.violet,
            letterSpacing: 0.8,
          ),
        ),
        const SizedBox(height: 4),
        Text(title, style: textTheme.headlineLarge),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: textTheme.bodyMedium?.copyWith(color: AppColors.muted),
        ),
      ],
    );
  }
}
