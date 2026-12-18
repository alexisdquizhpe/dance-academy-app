import 'package:dance_app/core/themes/app_colors.dart';
import 'package:dance_app/core/widgets/app_logo.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    required this.onResolved,
    this.hasSession,
    this.minDuration = const Duration(milliseconds: 5000),
  });

  /// Se llama cuando termina la espera, con el resultado de [hasSession].
  /// Aquí decides a dónde ir: Home (true) o Bienvenida (false).
  final ValueChanged<bool> onResolved;

  /// Comprueba si hay sesión guardada (por ejemplo, leer el token).
  /// Si no se pasa, se asume que no hay sesión.
  final Future<bool> Function()? hasSession;

  /// Tiempo mínimo que se muestra el splash, aunque la comprobación termine antes.
  final Duration minDuration;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _resolve();
  }

  Future<void> _resolve() async {
    final minDelay = Future<void>.delayed(widget.minDuration);

    var hasSession = false;
    try {
      hasSession = await (widget.hasSession?.call() ?? Future.value(false));
    } catch (_) {
      // Si falla la lectura del token, se trata como "sin sesión".
    }

    await minDelay;
    if (!mounted) return;
    widget.onResolved(hasSession);
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      // Iconos claros de la barra de estado sobre fondo oscuro.
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.inStudio,
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const AppLogo(size: 64, onDark: true),
                      const SizedBox(height: 20),
                      Text(
                        'ACADEMIA DE BAILE',
                        style: textTheme.labelSmall?.copyWith(
                          color: AppColors.lavender,
                          fontSize: 10,
                          letterSpacing: 2.5,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Madrid / Desde 2018',
                        style: textTheme.bodySmall?.copyWith(
                          color: AppColors.white.withValues(alpha: 0.6),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 24),
                child: Text(
                  'EL MOVIMIENTO NOS UNE',
                  style: textTheme.labelSmall?.copyWith(
                    color: AppColors.lavender,
                    fontSize: 10,
                    letterSpacing: 1.5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
