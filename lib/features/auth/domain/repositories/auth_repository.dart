import '../entities/user_profile.dart';

abstract interface class AuthRepository {
  /// Inicia sesión. Lanza [AuthFailure] si las credenciales son incorrectas.
  Future<UserProfile> login({required String email, required String password});

  /// Usuario con sesión activa, o null si no hay.
  Future<UserProfile?> currentUser();

  Future<void> logout();
}
