import 'package:dance_app/app/router/app_routes.dart';
import 'package:dance_app/core/themes/app_colors.dart';
import 'package:dance_app/core/utils/date_formatters.dart';
import 'package:dance_app/core/widgets/widgets.dart';
import 'package:dance_app/features/courses/domain/entities/course_detail.dart';
import 'package:dance_app/features/courses/domain/repositories/course_repository.dart';
import 'package:dance_app/features/courses/presentation/state/course_detail_cubit.dart';
import 'package:dance_app/features/courses/presentation/state/course_detail_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CourseDetailScreen extends StatelessWidget {
  const CourseDetailScreen({super.key, required this.courseId});

  final String courseId;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          CourseDetailCubit(context.read<CourseRepository>(), courseId)..load(),
      child: const _CourseDetailView(),
    );
  }
}

class _CourseDetailView extends StatelessWidget {
  const _CourseDetailView();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return BlocBuilder<CourseDetailCubit, CourseDetailState>(
      builder: (context, state) {
        final isLoading = state is CourseDetailLoading;
        final detail = switch (state) {
          CourseDetailLoaded(detail: final loaded) => loaded,
          _ => CourseDetail.placeholder,
        };

        return Scaffold(
          backgroundColor: AppColors.background,
          // El AppBar queda fuera del Skeletonizer: su título es fijo.
          appBar: AppBar(
            backgroundColor: AppColors.background,
            scrolledUnderElevation: 0,
            centerTitle: false,
            leadingWidth: 52,
            leading: AppBackButton(
              onPressed: () => context.canPop()
                  ? context.pop()
                  : context.go(AppRoutes.explore),
            ),
            title: Text(
              'Sobre el curso',
              style: textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          body: switch (state) {
            CourseDetailError(:final message) => ErrorView(
              message: message,
              onRetry: () => context.read<CourseDetailCubit>().load(),
            ),
            _ => _CourseDetailContent(detail: detail, isLoading: isLoading),
          },
          bottomNavigationBar: state is CourseDetailError
              ? null
              : _EnrollBar(detail: detail, isLoading: isLoading),
        );
      },
    );
  }
}

class _CourseDetailContent extends StatelessWidget {
  const _CourseDetailContent({required this.detail, required this.isLoading});

  final CourseDetail detail;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final course = detail.course;

    return Skeletonizer(
      enabled: isLoading,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: SizedBox(
                height: 220,
                width: double.infinity,
                child: AppImage(course.imageAsset),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                StatusTag(
                  label: course.level,
                  background: AppColors.lavender,
                  foreground: AppColors.violet,
                ),
                const SizedBox(width: 8),
                switch (detail.availability) {
                  CourseAvailability.available => const StatusTag(
                    label: 'Disponible',
                    background: AppColors.lavender,
                    foreground: AppColors.violet,
                  ),
                  CourseAvailability.full => const StatusTag.warning(
                    'Completa',
                  ),
                },
              ],
            ),
            const SizedBox(height: 8),
            Text(course.name, style: textTheme.headlineLarge),
            const SizedBox(height: 8),
            Text(
              detail.description,
              style: textTheme.bodyMedium?.copyWith(color: AppColors.muted),
            ),
            const SizedBox(height: 16),
            _InstructorCard(
              name: detail.instructorName,
              durationMinutes: detail.durationMinutes,
            ),
            const SizedBox(height: 20),
            Skeleton.ignore(
              child: Text('Próxima sesión', style: textTheme.titleMedium),
            ),
            const SizedBox(height: 8),
            _NextSessionCard(
              startsAt: detail.nextSessionAt,
              studio: detail.studio,
            ),
          ],
        ),
      ),
    );
  }
}

class _InstructorCard extends StatelessWidget {
  const _InstructorCard({required this.name, required this.durationMinutes});

  final String name;
  final int durationMinutes;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            const Icon(Icons.person_outline, size: 22, color: AppColors.violet),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Text(
                    'Instructor/a',
                    style: textTheme.labelSmall?.copyWith(
                      color: AppColors.muted,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            const Icon(Icons.schedule, size: 18, color: AppColors.violet),
            const SizedBox(width: 4),
            Text(
              '$durationMinutes min',
              style: textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w800),
            ),
          ],
        ),
      ),
    );
  }
}

class _NextSessionCard extends StatelessWidget {
  const _NextSessionCard({required this.startsAt, required this.studio});

  final DateTime startsAt;
  final String studio;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.lavender,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            const Icon(
              Icons.calendar_today_outlined,
              size: 16,
              color: AppColors.violet,
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                formatShortSchedule(startsAt),
                style: textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            Text(
              studio,
              style: textTheme.labelSmall?.copyWith(color: AppColors.muted),
            ),
          ],
        ),
      ),
    );
  }
}

class _EnrollBar extends StatelessWidget {
  const _EnrollBar({required this.detail, required this.isLoading});

  final CourseDetail detail;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final canEnroll =
        !isLoading && detail.availability == CourseAvailability.available;

    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(top: BorderSide(color: AppColors.border)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
          child: Skeletonizer(
            enabled: isLoading,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Skeleton.ignore(
                      child: Text(
                        'Precio por clase',
                        style: textTheme.bodySmall?.copyWith(
                          color: AppColors.muted,
                        ),
                      ),
                    ),
                    Text(
                      '${detail.course.price} €',
                      style: textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: canEnroll
                      ? () =>
                            context.push(AppRoutes.enrollment(detail.course.id))
                      : null,
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Inscribirme'),
                      SizedBox(width: 8),
                      Icon(Icons.arrow_forward, size: 18),
                    ],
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
