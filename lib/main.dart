import 'package:dance_app/app/router/app_router.dart';
import 'package:dance_app/core/themes/app_theme.dart';
import 'package:dance_app/features/auth/data/mock_auth_repository.dart';
import 'package:dance_app/features/auth/domain/repositories/auth_repository.dart';
import 'package:dance_app/features/courses/domain/repositories/course_repository.dart';
import 'package:dance_app/features/courses/data/mock_courses_repository.dart';
import 'package:dance_app/features/enrollment/data/mock_enrollement_repository.dart';
import 'package:dance_app/features/enrollment/domain/repositories/enrollment_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<AuthRepository>(create: (_) => MockAuthRepository()),
        RepositoryProvider<CourseRepository>(
          create: (_) => MockCoursesRepository(),
        ),
        RepositoryProvider<EnrollmentRepository>(
          create: (_) => MockEnrollmentRepository(),
        ),
      ],
      child: MaterialApp.router(
        title: 'Compás',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        routerConfig: appRouter,
      ),
    );
  }
}
