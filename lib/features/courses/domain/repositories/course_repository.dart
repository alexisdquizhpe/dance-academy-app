import 'package:dance_app/features/courses/domain/entities/course_detail.dart';

import '../entities/course.dart';

abstract interface class CourseRepository {
  Future<List<Course>> getCourses();

  /// Detalle completo de un curso. Lanza una excepción si no existe.
  Future<CourseDetail> getCourseById(String id);
}
