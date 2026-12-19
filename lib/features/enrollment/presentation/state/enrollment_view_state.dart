import 'package:dance_app/features/courses/domain/entities/course_detail.dart';

sealed class EnrollmentReviewState {
  const EnrollmentReviewState();
}

final class EnrollmentReviewLoading extends EnrollmentReviewState {
  const EnrollmentReviewLoading();
}

final class EnrollmentReviewReady extends EnrollmentReviewState {
  const EnrollmentReviewReady({
    required this.detail,
    required this.seats,
    this.isSubmitting = false,
    this.submitError,
  });

  final CourseDetail detail;
  final int seats;
  final bool isSubmitting;

  /// Mensaje del último intento de confirmar que falló (la pantalla lo muestra
  /// una vez y sigue en este mismo estado).
  final String? submitError;

  int get total => detail.course.price * seats;
}

/// La inscripción se confirmó: la pantalla avisa y navega.
final class EnrollmentReviewConfirmed extends EnrollmentReviewState {
  const EnrollmentReviewConfirmed({required this.detail, required this.seats});

  final CourseDetail detail;
  final int seats;
}

final class EnrollmentReviewError extends EnrollmentReviewState {
  const EnrollmentReviewError(this.message);

  final String message;
}
