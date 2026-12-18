import 'package:dance_app/features/courses/domain/entities/course.dart';
import 'package:dance_app/features/my_classes/domain/entity/session.dart';

import '../../../auth/domain/entities/user_profile.dart';

/// Todo lo que necesita la pantalla Home, reunido en un solo objeto.
class HomeData {
  const HomeData({
    required this.user,
    required this.featuredCourse,
    required this.featuredTitle,
    required this.upcomingSessions,
  });

  final UserProfile user;
  final Course featuredCourse;
  final String featuredTitle;
  final List<Session> upcomingSessions;

  /// Datos de relleno para que Skeletonizer dibuje los "huesos".
  /// Los textos tienen un largo parecido al de los reales.
  static final placeholder = HomeData(
    user: const UserProfile(
      id: '0',
      name: 'Nombre',
      avatarAsset: 'assets/images/avatar.jpg',
    ),
    featuredCourse: const Course(
      id: '0',
      name: 'Curso',
      level: 'Nivel',
      price: 0,
      imageAsset: 'assets/images/salsa.jpg',
    ),
    featuredTitle: 'Título del curso destacado',
    upcomingSessions: [
      Session(
        id: '0',
        courseName: 'Nombre de clase',
        imageAsset: 'assets/images/hiphop.jpg',
        startsAt: DateTime(2026, 1, 1, 18, 30),
        studio: 'Estudio A',
        status: SessionStatus.enrolled,
      ),
    ],
  );
}
