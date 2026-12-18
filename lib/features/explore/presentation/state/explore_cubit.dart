import 'package:dance_app/features/courses/domain/repositories/course_repository.dart';
import 'package:dance_app/features/explore/presentation/state/explore_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ExploreCubit extends Cubit<ExploreState> {
  ExploreCubit(this._repository) : super(const ExploreLoading());

  final CourseRepository _repository;

  /// Carga (o recarga) el catálogo. Sirve también para "Reintentar".
  Future<void> load() async {
    emit(const ExploreLoading());
    try {
      final courses = await _repository.getCourses();
      if (isClosed) return;
      emit(ExploreLoaded(courses));
    } catch (_) {
      if (isClosed) return;
      emit(const ExploreError('No pudimos cargar los cursos.'));
    }
  }
}
