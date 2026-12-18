import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/failures/auth_failure.dart';
import '../../domain/repositories/auth_repository.dart';
import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this._repository) : super(const LoginInitial());

  final AuthRepository _repository;

  Future<void> submit(String email, String password) async {
    if (state is LoginLoading) return; // evita doble envío

    emit(const LoginLoading());
    try {
      final user = await _repository.login(email: email, password: password);
      if (isClosed) return;
      emit(LoginSuccess(user));
    } on AuthFailure catch (e) {
      if (isClosed) return;
      emit(LoginFailure(e.message));
    } catch (_) {
      if (isClosed) return;
      emit(const LoginFailure('No pudimos iniciar sesión. Intenta de nuevo.'));
    }
  }
}
