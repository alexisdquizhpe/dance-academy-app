import 'package:dance_app/core/themes/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Logo de Compás: ícono + wordmark. Reemplaza el ícono por tu SVG real.
///
/// [size] es el lado del cuadrado del ícono; el texto se escala con él.
/// [onDark] usa la variante para fondos oscuros.
class AppLogo extends StatelessWidget {
  const AppLogo({super.key, this.size = 36, this.onDark = false});

  final double size;
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            color: onDark ? AppColors.lavender : AppColors.violet,
            borderRadius: BorderRadius.circular(size * 0.28),
          ),
          child: SizedBox(
            width: size,
            height: size,
            child: Icon(
              Icons.graphic_eq,
              color: onDark ? AppColors.inStudio : AppColors.white,
              size: size * 0.6,
            ),
          ),
        ),
        SizedBox(width: size * 0.22),
        Text(
          'compás',
          style: textTheme.titleLarge?.copyWith(
            fontSize: size * 0.62,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.5,
            color: onDark ? AppColors.white : AppColors.ink,
          ),
        ),
      ],
    );
  }
}
