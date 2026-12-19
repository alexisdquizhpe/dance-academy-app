import 'package:dance_app/features/courses/data/mock_course_details.dart';
import 'package:dance_app/features/courses/domain/entities/course.dart';
import 'package:dance_app/features/courses/domain/entities/course_detail.dart';
import 'package:dance_app/features/courses/domain/repositories/course_repository.dart';

import 'mock_courses.dart';

class MockCoursesRepository implements CourseRepository {
  const MockCoursesRepository({this.shouldFail = false});

  /// Ponlo en true para probar la vista de error.
  final bool shouldFail;

  Future<void> _simulateNetwork() async {
    await Future<void>.delayed(const Duration(seconds: 2));
    if (shouldFail) throw Exception('No se pudo cargar los cursos.');
  }

  @override
  Future<List<Course>> getCourses() async {
    await _simulateNetwork();
    return mockCourses;
  }

  @override
  Future<CourseDetail> getCourseById(String id) async {
    await _simulateNetwork();
    return mockCourseDetails.firstWhere(
      (detail) => detail.course.id == id,
      orElse: () => throw Exception('Curso no encontrado: $id'),
    );
  }
}
