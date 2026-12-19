import 'package:dance_app/features/courses/domain/repositories/course_repository.dart';
import 'package:dance_app/features/enrollment/domain/repositories/enrollment_repository.dart';
import 'package:dance_app/features/enrollment/presentation/state/enrollment_view_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EnrollmentReviewCubit extends Cubit<EnrollmentReviewState> {
  EnrollmentReviewCubit({
    required this._courses,
    required this._enrollments,
    required this._courseId,
  }) : super(const EnrollmentReviewLoading());

  final CourseRepository _courses;
  final EnrollmentRepository _enrollments;
  final String _courseId;

  /// Carga la sesión a revisar. Sirve también para "Reintentar".
  Future<void> load() async {
    emit(const EnrollmentReviewLoading());
    try {
      final detail = await _courses.getCourseById(_courseId);
      if (isClosed) return;
      emit(EnrollmentReviewReady(detail: detail, seats: 1));
    } catch (_) {
      if (isClosed) return;
      emit(const EnrollmentReviewError('No pudimos cargar la sesión.'));
    }
  }

  void selectSeats(int seats) {
    final current = state;
    if (current is! EnrollmentReviewReady || current.isSubmitting) return;
    emit(EnrollmentReviewReady(detail: current.detail, seats: seats));
  }

  Future<void> confirm() async {
    final current = state;
    if (current is! EnrollmentReviewReady || current.isSubmitting) return;

    emit(
      EnrollmentReviewReady(
        detail: current.detail,
        seats: current.seats,
        isSubmitting: true,
      ),
    );
    try {
      await _enrollments.enroll(
        courseId: current.detail.course.id,
        seats: current.seats,
      );
      if (isClosed) return;
      emit(
        EnrollmentReviewConfirmed(detail: current.detail, seats: current.seats),
      );
    } catch (_) {
      if (isClosed) return;
      emit(
        EnrollmentReviewReady(
          detail: current.detail,
          seats: current.seats,
          submitError:
              'No pudimos confirmar tu inscripción. Inténtalo de nuevo.',
        ),
      );
    }
  }
}
