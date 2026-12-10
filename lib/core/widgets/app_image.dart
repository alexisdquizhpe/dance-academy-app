import 'package:dance_app/core/themes/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class AppImage extends StatelessWidget {
  const AppImage(this.asset, {super.key, this.fit = BoxFit.cover});

  final String asset;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      asset,
      fit: fit,
      errorBuilder: (context, error, stackTrace) => const ColoredBox(
        color: AppColors.lavender,
        child: Center(
          child: Icon(Icons.image_outlined, color: AppColors.violet),
        ),
      ),
    );
  }
}
