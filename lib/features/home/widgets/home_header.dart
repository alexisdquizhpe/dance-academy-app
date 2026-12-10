import 'package:dance_app/core/widgets/app_image.dart';
import 'package:dance_app/core/themes/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key, required this.avatarAsset});

  final String avatarAsset;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            // Reemplaza por tu logo real (SVG o asset).
            DecoratedBox(
              decoration: BoxDecoration(
                color: AppColors.violet,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const SizedBox(
                width: 36,
                height: 36,
                child: Icon(Icons.graphic_eq, color: AppColors.white, size: 22),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              'compás.',
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
                letterSpacing: -0.5,
              ),
            ),
          ],
        ),
        ClipOval(
          child: SizedBox(width: 44, height: 44, child: AppImage(avatarAsset)),
        ),
      ],
    );
  }
}
