import 'package:dance_app/core/themes/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Bloque "etiqueta + titular + subtítulo" al inicio de una pantalla.
/// [onDark] usa la variante para fondos oscuros.
class ScreenHeading extends StatelessWidget {
  const ScreenHeading({
    super.key,
    required this.label,
    required this.subtitle,
    required this.title,
    this.onDark = false,
  });

  final String label;
  final String title;
  final String subtitle;
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    final labelColor = onDark ? AppColors.lavender : AppColors.violet;
    final titleColor = onDark ? AppColors.white : AppColors.ink;
    final subtitleColor = onDark
        ? AppColors.white.withValues(alpha: 0.7)
        : AppColors.muted;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: textTheme.labelSmall?.copyWith(
            color: labelColor,
            letterSpacing: 0.8,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          title,
          style: textTheme.headlineLarge?.copyWith(color: titleColor),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: textTheme.bodyMedium?.copyWith(color: subtitleColor),
        ),
      ],
    );
  }
}
