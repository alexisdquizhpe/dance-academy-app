import 'package:dance_app/features/courses/domain/entities/course.dart';

enum CourseAvailability { available, full }

/// Todo lo que muestra la pantalla "Sobre el curso".
/// [Course] es el resumen para listas; este es el detalle de un curso.
class CourseDetail {
  const CourseDetail({
    required this.course,
    required this.description,
    required this.instructorName,
    required this.durationMinutes,
    required this.nextSessionAt,
    required this.studio,
    required this.availability,
  });

  final Course course;
  final String description;
  final String instructorName;
  final int durationMinutes;
  final DateTime nextSessionAt;
  final String studio;
  final CourseAvailability availability;

  /// Datos de relleno para que Skeletonizer dibuje los "huesos".
  /// Los textos tienen un largo parecido al de los reales.
  static final placeholder = CourseDetail(
    course: const Course(
      id: '0',
      name: 'Nombre del curso',
      level: 'Principiante',
      price: 18,
      imageAsset: 'assets/images/salsa.jpg',
    ),
    description:
        'Descripción del curso con un largo parecido al real, para que '
        'el esqueleto ocupe un espacio creíble en la pantalla.',
    instructorName: 'Nombre Apellido',
    durationMinutes: 60,
    nextSessionAt: DateTime(2026, 1, 1, 18),
    studio: 'Estudio A',
    availability: CourseAvailability.available,
  );
}
