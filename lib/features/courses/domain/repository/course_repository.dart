import '../entities/course.dart';

abstract interface class CourseRepository {
  Future<List<Course>> getCourses();

  /// Lanza una excepción si el curso no existe.
  Future<Course> getCourseById(String id);
}
