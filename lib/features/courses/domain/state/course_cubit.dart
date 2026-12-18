import 'package:dance_app/features/courses/domain/repository/course_repository.dart';
import 'package:dance_app/features/courses/domain/state/course_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CourseCubit extends Cubit<CourseState> {
  CourseCubit(this._repository) : super(const CourseLoading());

  final CourseRepository _repository;

  Future<void> load() async {
    emit(const CourseLoading());
    try {
      final data = await _repository.getCourses();
      if (isClosed) return;
      emit(CourseLoaded(data));
    } catch (e) {
      if (isClosed) return;
      emit(const CourseError('No pudimos cargar los cursos.'));
    }
  }
}
