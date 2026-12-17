import 'package:dance_app/core/widgets/app_bottom_nav.dart';
import 'package:dance_app/core/widgets/info_banner.dart';
import 'package:dance_app/core/widgets/status_tag.dart';
import 'package:dance_app/features/home/widgets/featured_course_card.dart';
import 'package:dance_app/features/home/widgets/greeting_section.dart';
import 'package:dance_app/features/home/widgets/home_header.dart';
import 'package:dance_app/features/home/widgets/quick_actions.dart';
import 'package:dance_app/features/home/widgets/section_header.dart';
import 'package:dance_app/features/home/widgets/upcoming_class_card.dart';
import 'package:dance_app/core/themes/app_colors.dart';
import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, this.userName = 'Sofia'});

  final String userName;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const HomeHeader(avatarAsset: 'assets/images/avatar.png'),
              const SizedBox(height: 20),
              GreetingSection(userName: userName),
              const SizedBox(height: 20),
              const FeaturedCourseCard(
                imageAsset: 'assets/images/salsa.png',
                title: 'Salsa desde cero',
              ),
              const SizedBox(height: 16),
              const QuickActions(),
              const SizedBox(height: 24),
              const SectionHeader(
                title: 'Proximas clases',
                actionLabel: 'Ver mis clases',
              ),
              const SizedBox(height: 8),
              const UpcomingClassCard(
                imageAsset: 'assets/images/hiphop.png',
                schedule: 'Mié 9 dic · 18:30 · Estudio A',
                status: StatusTag.success('Inscrita'),
                title: 'Hip hop',
              ),
              const SizedBox(height: 16),
              // falta editar icon
              const InfoBanner(
                title: 'Ven con alguien',
                subtitle: 'Clase de prueba gratis para tu invitado',
                lightTheme: false,
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: AppBottomNav(onSelected: (_) {}, selectedIndex: 0),
    );
  }
}
