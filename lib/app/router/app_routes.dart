final class AppRoutes {
  const AppRoutes._();

  static const splash = '/splash';
  static const welcome = '/welcome';
  static const login = '/login';

  static const home = '/home';
  static const explore = '/explore';
  static const myClasses = '/my-classes';
  static const profile = '/profile';

  /// Segmento relativo a [explore]: /explore/course/:id
  static const courseDetailSegment = 'course/:id';

  /// Ruta completa del detalle: /explore/course/salsa
  static String courseDetail(String id) => '$explore/course/$id';

  /// Segmento relativo a [courseDetail]: /explore/course/:id/enroll
  static const enrollmentSegment = 'enroll';

  /// Ruta completa de la revisión de inscripción: /explore/course/salsa/enroll
  static String enrollment(String courseId) =>
      '${courseDetail(courseId)}/$enrollmentSegment';
}
