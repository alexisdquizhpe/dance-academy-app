import 'package:dance_app/core/themes/theme.dart';
import 'package:material_ui/material_ui.dart';

class QuickActions extends StatelessWidget {
  const QuickActions({super.key, this.onSchedulesTap, this.onExploreTap});

  final VoidCallback? onSchedulesTap;
  final VoidCallback? onExploreTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _TonalAction(
            icon: Icons.calendar_today_outlined,
            label: 'Ver horarios',
            onPressed: onSchedulesTap,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _TonalAction(
            icon: Icons.explore_outlined,
            label: 'Explorar cursos',
            onPressed: onExploreTap,
          ),
        ),
      ],
    );
  }
}

class _TonalAction extends StatelessWidget {
  const _TonalAction({
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  final IconData icon;
  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return FilledButton.icon(
      onPressed: onPressed ?? () {},
      icon: Icon(icon, size: 18),
      label: Text(label),
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.lavender,
        foregroundColor: AppColors.violet,
        minimumSize: const Size.fromHeight(48),
        padding: const EdgeInsets.symmetric(horizontal: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        textStyle: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
      ),
    );
  }
}
