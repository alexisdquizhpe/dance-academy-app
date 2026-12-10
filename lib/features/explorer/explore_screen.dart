import 'package:dance_app/core/themes/app_colors.dart';
import 'package:dance_app/core/widgets/screen_heading.dart';
import 'package:dance_app/core/widgets/widgets.dart';
import 'package:dance_app/features/courses/domain/course.dart';
import 'package:dance_app/features/courses/presentation/widgets/course_card.dart';
import 'package:dance_app/features/home/widgets/section_header.dart';
import 'package:material_ui/material_ui.dart';

class ExploreScreen extends StatelessWidget {
  const ExploreScreen({super.key, this.courses = mockCourses});

  final List<Course> courses;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        scrolledUnderElevation: 0,
        centerTitle: false,
        title: Text(
          'Catálogo de cursos',
          style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
        ),
      ),
      body: SingleChildScrollView(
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
            const SectionHeader(
              title: 'Calendario',
              actionLabel: 'Ver horarios',
            ),
          ],
        ),
      ),
      bottomNavigationBar: AppBottomNav(selectedIndex: 1, onSelected: (_) {}),
    );
  }
}
