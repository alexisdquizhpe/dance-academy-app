import 'package:dance_app/core/themes/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class AppBottomNav extends StatelessWidget {
  const AppBottomNav({
    super.key,
    required this.onSelected,
    required this.selectedIndex,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelected;

  static const _items = [
    (Icons.home_outlined, 'Inicio'),
    (Icons.explore_outlined, 'Explorar'),
    (Icons.calendar_today_outlined, 'Mis clases'),
    (Icons.person_outline, 'Perfil'),
  ];

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: selectedIndex,
      onDestinationSelected: onSelected,
      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      destinations: [
        for (final (icon, label) in _items)
          NavigationDestination(
            icon: Icon(icon, color: AppColors.muted),
            selectedIcon: Icon(icon, color: AppColors.violet),
            label: label,
          ),
      ],
    );
  }
}
