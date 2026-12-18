import 'package:dance_app/core/themes/theme.dart';
import 'package:material_ui/material_ui.dart';

/// Botón de volver: cuadrado lavanda con flecha violeta.
class AppBackButton extends StatelessWidget {
  const AppBackButton({super.key, this.onPressed});

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 12),
      child: Material(
        color: AppColors.lavender,
        borderRadius: BorderRadius.circular(12),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onPressed ?? () => Navigator.of(context).maybePop(),
          child: const Icon(
            Icons.arrow_back,
            size: 20,
            color: AppColors.violet,
          ),
        ),
      ),
    );
  }
}
