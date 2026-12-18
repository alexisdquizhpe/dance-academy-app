import 'package:dance_app/features/courses/domain/entities/course.dart';

sealed class ExploreState {
  const ExploreState();
}

final class ExploreLoading extends ExploreState {
  const ExploreLoading();
}

final class ExploreLoaded extends ExploreState {
  const ExploreLoaded(this.courses);

  final List<Course> courses;
}

final class ExploreError extends ExploreState {
  const ExploreError(this.message);

  final String message;
}
