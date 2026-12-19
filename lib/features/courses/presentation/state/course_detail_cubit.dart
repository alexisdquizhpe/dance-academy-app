import 'package:dance_app/features/courses/domain/repositories/course_repository.dart';
import 'package:dance_app/features/courses/presentation/state/course_detail_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CourseDetailCubit extends Cubit<CourseDetailState> {
  CourseDetailCubit(this._repository, this._courseId)
    : super(const CourseDetailLoading());

  final CourseRepository _repository;
  final String _courseId;

  /// Carga (o recarga) el detalle. Sirve también para "Reintentar".
  Future<void> load() async {
    emit(const CourseDetailLoading());
    try {
      final detail = await _repository.getCourseById(_courseId);
      if (isClosed) return;
      emit(CourseDetailLoaded(detail));
    } catch (_) {
      if (isClosed) return;
      emit(const CourseDetailError('No pudimos cargar el curso.'));
    }
  }
}
