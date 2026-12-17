import 'package:dance_app/core/themes/theme.dart';
import 'package:dance_app/core/widgets/info_banner.dart';
import 'package:dance_app/features/home/widgets/section_header.dart';
import 'package:material_ui/material_ui.dart';
import 'package:dance_app/core/widgets/widgets.dart';

class MyClassesScreen extends StatelessWidget {
  const MyClassesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        centerTitle: false,
        elevation: 0,
        title: Text('Area de estudiante', style: textTheme.titleSmall),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              ScreenHeading(
                label: 'TUS RESERVAS',
                title: 'Mis clases',
                subtitle: 'Consulta tus inscripciones y próximas sesiones.',
              ),
              const SizedBox(height: 20),
              const SectionHeader(
                title: 'Proximas sesiones',
                actionLabel: 'N/a',
              ),
              const SizedBox(height: 8),

              // lista de sesiones
              const SizedBox(height: 12),
              const InfoBanner(
                title: 'Nos Vemos en el estudio',
                subtitle: 'Calle del Pez 21, Madrid. Llega 10 min antes.',
              ),
              const SizedBox(height: 12),
              // outlined button
              Row(crossAxisAlignment: CrossAxisAlignment.center),
            ],
          ),
        ),
      ),
    );
  }
}
