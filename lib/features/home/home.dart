import 'package:dance_app/app/router/app_routes.dart';
import 'package:dance_app/core/utils/date_formatters.dart';
import 'package:dance_app/core/widgets/app_bottom_nav.dart';
import 'package:dance_app/core/widgets/info_banner.dart';
import 'package:dance_app/core/widgets/screen_heading.dart';
import 'package:dance_app/core/widgets/status_tag.dart';
import 'package:dance_app/features/home/domain/data/mock_home_repository.dart';
import 'package:dance_app/features/home/domain/entities/home_data.dart';
import 'package:dance_app/features/home/domain/state/home_cubit.dart';
import 'package:dance_app/features/home/domain/state/home_state.dart';
import 'package:dance_app/features/home/widgets/featured_course_card.dart';
import 'package:dance_app/features/home/widgets/greeting_section.dart';
import 'package:dance_app/features/home/widgets/home_header.dart';
import 'package:dance_app/features/home/widgets/quick_actions.dart';
import 'package:dance_app/features/home/widgets/section_header.dart';
import 'package:dance_app/features/home/widgets/upcoming_class_card.dart';
import 'package:dance_app/core/themes/app_colors.dart';
import 'package:dance_app/features/my_classes/presentation/widgets/session_status_.x.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeCubit(const MockHomeRepository())..load(),
      child: const _HomeView(),
    );
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) => switch (state) {
            HomeLoading() => _HomeContent(
              data: HomeData.placeholder,
              isLoading: true,
            ),
            HomeLoaded(:final data) => _HomeContent(
              data: data,
              isLoading: false,
            ),
            HomeError(:final message) => _HomeErrorView(
              message: message,
              onRetry: () => context.read<HomeCubit>().load(),
            ),
          },
        ),
      ),
    );
  }
}

class _HomeContent extends StatelessWidget {
  const _HomeContent({required this.data, required this.isLoading});

  final HomeData data;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: isLoading,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HomeHeader(avatarAsset: data.user.avatarAsset),
            const SizedBox(height: 20),
            ScreenHeading(
              label: 'ESTA SEMANA EN COMPAS',
              subtitle: 'Un buen dia para moverte.',
              title: 'Hola ${data.user.name}',
            ),
            // GreetingSection(userName: userName),
            const SizedBox(height: 20),
            Skeleton.leaf(
              child: FeaturedCourseCard(
                imageAsset: 'assets/images/salsa.png',
                title: 'Salsa desde cero',
                onTap: () => context.go(AppRoutes.explore),
              ),
            ),
            const SizedBox(height: 16),
            Skeleton.ignore(
              child: QuickActions(
                onExploreTap: () => context.go(AppRoutes.explore),
              ),
            ),
            const SizedBox(height: 24),
            Skeleton.ignore(
              child: SectionHeader(
                title: 'Proximas clases',
                actionLabel: 'Ver mis clases',
                onActionTap: () => context.go(AppRoutes.myClasses),
              ),
            ),
            const SizedBox(height: 8),
            for (final session in data.upcomingSessions)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: UpcomingClassCard(
                  imageAsset: session.imageAsset,
                  title: session.courseName,
                  schedule: formatSessionSchedule(
                    session.startsAt,
                    session.studio,
                  ),
                  status: session.status.tag,
                ),
              ),

            // const UpcomingClassCard(
            //   imageAsset: 'assets/images/hiphop.png',
            //   title: 'Hip hop',
            //   schedule: 'Mié 9 dic · 18:30 · Estudio A',
            //   status: StatusTag.success('Inscrita'),
            // ),
            const SizedBox(height: 16),
            // falta editar icon
            const Skeleton.ignore(
              child: InfoBanner(
                icon: Icons.star_sharp,
                title: 'Ven con alguien',
                subtitle: 'Clase de prueba gratis para tu invitado',
                lightTheme: false,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeErrorView extends StatelessWidget {
  const _HomeErrorView({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.wifi_off_rounded,
              size: 40,
              color: AppColors.muted,
            ),
            const SizedBox(height: 12),
            Text(
              message,
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium?.copyWith(color: AppColors.muted),
            ),
            const SizedBox(height: 20),
            FilledButton(onPressed: onRetry, child: const Text('Reintentar')),
          ],
        ),
      ),
    );
  }
}
