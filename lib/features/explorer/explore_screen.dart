import 'package:dance_app/core/themes/app_colors.dart';
import 'package:dance_app/core/widgets/error_view.dart';
import 'package:dance_app/core/widgets/widgets.dart';
import 'package:dance_app/features/courses/domain/entities/course.dart';
import 'package:dance_app/features/courses/domain/repository/course_repository.dart';
import 'package:dance_app/features/courses/presentation/widgets/course_card.dart';
import 'package:dance_app/features/explorer/data/mock_courses.dart';
import 'package:dance_app/features/explorer/domain/state/explore_cubit.dart';
import 'package:dance_app/features/explorer/domain/state/explore_state.dart';
import 'package:dance_app/features/home/widgets/section_header.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:skeletonizer/skeletonizer.dart';

// datos placeholder
final _placeholderCourses = List.generate(
  6,
  (i) => Course(
    id: 'placeholder-$i',
    imageAsset: 'assets/images/salsa.jpg',
    level: 'Principiante',
    name: 'Nombre curso',
    price: 18,
  ),
);

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return BlocProvider(
      create: (context) =>
          ExploreCubit(context.read<CourseRepository>())..load(),
      child: const _ExploreView(),
    );
  }
}

class _ExploreView extends StatelessWidget {
  const _ExploreView();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.background,
      // El App Bar queda fuera del Skeletonizar.
      appBar: AppBar(
        backgroundColor: AppColors.background,
        scrolledUnderElevation: 0,
        centerTitle: false,
        title: Text(
          'Catálogo de cursos',
          style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
        ),
      ),
      body: BlocBuilder<ExploreCubit, ExploreState>(
        builder: (context, state) => switch (state) {
          ExploreLoading() => _ExploreContent(
            courses: _placeholderCourses,
            isLoading: true,
          ),
          ExploreLoaded(:final courses) => _ExploreContent(
            courses: courses,
            isLoading: false,
          ),
          ExploreError(:final message) => ErrorView(
            message: message,
            onRetry: () => context.read<ExploreCubit>().load(),
          ),
        },
      ),
    );
  }
}

class _ExploreContent extends StatelessWidget {
  const _ExploreContent({required this.courses, required this.isLoading});

  final List<Course> courses;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return Skeletonizer(
      enabled: isLoading,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ScreenHeading(
              label: '${courses.length} ESTILOS PARA MOVERTE',
              title: 'Explora',
              subtitle: 'Elige un estilo y encuentra tu próxima clase.',
            ),
            const SizedBox(height: 16),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              itemCount: courses.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1.05,
              ),
              itemBuilder: (context, index) =>
                  CourseCard(course: courses[index], onTap: () {}),
            ),
            const SizedBox(height: 24),
            const Skeleton.ignore(
              child: SectionHeader(
                title: 'Calendario',
                actionLabel: 'Ver horarios',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
