import 'package:dance_app/features/auth/domain/entities/user_profile.dart';
import 'package:dance_app/features/courses/data/mock_courses.dart';
import 'package:dance_app/features/home/domain/entities/home_data.dart';
import 'package:dance_app/features/home/domain/repositories/home_repository.dart';
import 'package:dance_app/features/my_classes/domain/entity/session.dart';

class MockHomeRepository implements HomeRepository {
  const MockHomeRepository({this.shouldFail = false});

  /// Ponlo en true para probar la vista de error.
  final bool shouldFail;

  @override
  Future<HomeData> load() async {
    await Future<void>.delayed(const Duration(seconds: 2));

    if (shouldFail) throw Exception('No se pudo cargar la información.');

    return HomeData(
      user: const UserProfile(
        id: '1',
        name: 'Sofía',
        avatarAsset: 'assets/images/avatar.jpg',
      ),
      featuredCourse: mockCourses.first,
      featuredTitle: 'Salsa desde cero',
      upcomingSessions: [
        Session(
          id: 's1',
          courseName: 'Hip hop',
          imageAsset: 'assets/images/hiphop.jpg',
          startsAt: DateTime(2026, 12, 9, 18, 30),
          studio: 'Estudio A',
          status: SessionStatus.enrolled,
        ),
      ],
    );
  }
}
