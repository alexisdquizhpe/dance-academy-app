import 'package:dance_app/features/auth/domain/entities/user_profile.dart';
import 'package:dance_app/features/auth/domain/failures/auth_failure.dart';
import 'package:dance_app/features/auth/domain/repositories/auth_repository.dart';

/// Repositorio de prueba. La sesión vive solo en memoria: se pierde al
/// cerrar la app. Credenciales válidas:
///   correo:     sofia@ejemplo.com
///   contraseña: 12345678
class MockAuthRepository implements AuthRepository {
  static const _validEmail = 'sofia@ejemplo.com';
  static const _validPassword = '12345678';

  static const _user = UserProfile(
    id: '1',
    name: 'Sofía',
    avatarAsset: 'assets/images/avatar.jpg',
  );

  UserProfile? _session;

  @override
  Future<UserProfile> login({
    required String email,
    required String password,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 1500));

    final isValid =
        email.trim().toLowerCase() == _validEmail && password == _validPassword;
    if (!isValid) {
      throw const AuthFailure('Correo o contraseña incorrectos.');
    }

    return _session = _user;
  }

  @override
  Future<UserProfile?> currentUser() async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    return _session;
  }

  @override
  Future<void> logout() async {
    _session = null;
  }
}
