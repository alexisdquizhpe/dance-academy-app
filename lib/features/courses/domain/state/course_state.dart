import 'package:dance_app/features/courses/domain/entities/course.dart';

sealed class CourseState {
  const CourseState();
}

final class CourseLoading extends CourseState {
  const CourseLoading();
}

final class CourseLoaded extends CourseState {
  const CourseLoaded(this.data);
  // final Course data
  final List<Course> data; //
}

final class CourseError extends CourseState {
  const CourseError(this.message);
  final String message;
}
