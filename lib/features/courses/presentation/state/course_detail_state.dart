import 'package:dance_app/features/courses/domain/entities/course_detail.dart';

sealed class CourseDetailState {
  const CourseDetailState();
}

final class CourseDetailLoading extends CourseDetailState {
  const CourseDetailLoading();
}

final class CourseDetailLoaded extends CourseDetailState {
  const CourseDetailLoaded(this.detail);

  final CourseDetail detail;
}

final class CourseDetailError extends CourseDetailState {
  const CourseDetailError(this.message);

  final String message;
}
