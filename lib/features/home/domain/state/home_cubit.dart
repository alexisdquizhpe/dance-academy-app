import 'package:dance_app/features/home/domain/repositories/home_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._repository) : super(const HomeLoading());

  final HomeRepository _repository;

  /// Carga (o recarga) los datos de Home. Sirve también para "Reintentar".
  Future<void> load() async {
    emit(const HomeLoading());
    try {
      final data = await _repository.load();
      if (isClosed) return; // la pantalla se cerró mientras cargaba
      emit(HomeLoaded(data));
    } catch (e) {
      if (isClosed) return;
      emit(const HomeError('No pudimos cargar tu información.'));
    }
  }
}
