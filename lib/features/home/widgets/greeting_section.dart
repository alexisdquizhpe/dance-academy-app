import 'package:dance_app/core/themes/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class GreetingSection extends StatelessWidget {
  const GreetingSection({super.key, required this.userName});

  final String userName;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'ESTA SEMANA EN COMPÁS',
          style: textTheme.labelSmall?.copyWith(
            color: AppColors.violet,
            letterSpacing: 0.8,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'Hola, $userName.',
          style: textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.w800),
        ),
        const SizedBox(height: 4),
        Text(
          'un buen día para moverte',
          style: textTheme.bodyMedium?.copyWith(
            color: AppColors.muted,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
