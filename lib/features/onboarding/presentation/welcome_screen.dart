import 'package:dance_app/core/themes/app_colors.dart';
import 'package:dance_app/core/widgets/app_image.dart';
import 'package:dance_app/core/widgets/app_logo.dart';
import 'package:dance_app/core/widgets/screen_heading.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key, this.onCreateAccount, this.onLogin});

  final VoidCallback? onCreateAccount;
  final VoidCallback? onLogin;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      // Íconos claros de la barra de estado sobre fondo oscuro.
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.inStudio,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AppLogo(size: 32, onDark: true),
                const SizedBox(height: 16),

                // La imagen toma todo el alto que sobra, así no desborda
                // en pantallas pequeñas.
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        const AppImage('assets/images/welcome.jpg'),
                        Positioned(
                          top: 12,
                          left: 12,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              color: AppColors.inStudio.withValues(alpha: 0.7),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              child: Text(
                                '01 / ESTUDIO DE DANZA',
                                style: textTheme.labelSmall?.copyWith(
                                  color: AppColors.white,
                                  letterSpacing: 0.6,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),

                const ScreenHeading(
                  onDark: true,
                  label: 'TU ACADEMIA, A TU RITMO',
                  title: 'Haz espacio\npara bailar.',
                  subtitle:
                      'Descubre nuevos estilos, encuentra tu horario y reserva '
                      'tu próxima clase en un solo lugar.',
                ),
                const SizedBox(height: 24),

                FilledButton(
                  onPressed: onCreateAccount ?? () {},
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.lavender,
                    foregroundColor: AppColors.inStudio,
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Crear una cuenta'),
                      SizedBox(width: 8),
                      Icon(Icons.arrow_forward, size: 18),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                Center(
                  child: TextButton(
                    onPressed: onLogin ?? () {},
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.lavender,
                    ),
                    child: Text(
                      'Ya tengo una cuenta',
                      style: textTheme.bodyMedium?.copyWith(
                        color: AppColors.lavender,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
