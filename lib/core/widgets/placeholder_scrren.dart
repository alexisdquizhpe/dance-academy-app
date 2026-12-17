import 'package:dance_app/core/themes/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Pantalla temporal para pestañas que aún no se construyen.
class PlaceholderScreen extends StatelessWidget {
  const PlaceholderScreen({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        scrolledUnderElevation: 0,
        centerTitle: false,
        title: Text(title),
      ),
      body: Center(
        child: Text(
          'Próximamente',
          style: Theme.of(context).textTheme.bodyMedium
              ?.copyWith(color: AppColors.muted),
        ),
      ),
    );
  }
}
