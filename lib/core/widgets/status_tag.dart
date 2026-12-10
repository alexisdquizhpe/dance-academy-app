import 'package:dance_app/core/themes/theme.dart';
import 'package:material_ui/material_ui.dart';

class StatusTag extends StatelessWidget {
  const StatusTag({
    super.key,
    required this.label,
    required this.background,
    required this.foreground,
  });

  const StatusTag.success(String label, {Key? key})
    : this(
        key: key,
        label: label,
        background: AppColors.successBg,
        foreground: AppColors.success,
      );

  const StatusTag.warning(String label, {Key? key})
    : this(
        key: key,
        label: label,
        background: AppColors.warningBg,
        foreground: AppColors.warning,
      );

  final String label;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelMedium
              ?.copyWith(color: foreground, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}
