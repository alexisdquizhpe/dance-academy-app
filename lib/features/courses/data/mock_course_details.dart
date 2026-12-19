import 'package:dance_app/features/courses/data/mock_courses.dart';
import 'package:dance_app/features/courses/domain/entities/course_detail.dart';

CourseDetail _detail(
  String id, {
  required String description,
  required String instructorName,
  required int durationMinutes,
  required DateTime nextSessionAt,
  String studio = 'Estudio A',
  CourseAvailability availability = CourseAvailability.available,
}) {
  return CourseDetail(
    course: mockCourses.firstWhere((course) => course.id == id),
    description: description,
    instructorName: instructorName,
    durationMinutes: durationMinutes,
    nextSessionAt: nextSessionAt,
    studio: studio,
    availability: availability,
  );
}

// Salsa, Contemporánea y K-pop siguen los textos del diseño.
// El resto son datos inventados solo para probar.
final mockCourseDetails = <CourseDetail>[
  _detail(
    'salsa',
    description:
        'Aprende el paso básico, los giros y la conexión en pareja. '
        'No necesitas experiencia ni venir con alguien.',
    instructorName: 'Valentina Cruz',
    durationMinutes: 60,
    nextSessionAt: DateTime(2026, 12, 7, 18),
  ),
  _detail(
    'bachata',
    description:
        'Trabaja el ritmo, el paso lateral y el movimiento de cadera, '
        'con giros y figuras para nivel intermedio.',
    instructorName: 'Diego Ríos',
    durationMinutes: 60,
    nextSessionAt: DateTime(2026, 12, 8, 19, 30),
  ),
  _detail(
    'hiphop',
    description:
        'Fundamentos del groove, el rebote y la actitud, con una '
        'coreografía corta para cerrar cada clase.',
    instructorName: 'Nico Vega',
    durationMinutes: 60,
    nextSessionAt: DateTime(2026, 12, 9, 18, 30),
  ),
  _detail(
    'ballet',
    description:
        'Barra, centro y trabajo de postura para construir una base '
        'técnica sólida desde cero.',
    instructorName: 'Clara Montes',
    durationMinutes: 75,
    nextSessionAt: DateTime(2026, 12, 10, 17),
    availability: CourseAvailability.full,
  ),
  _detail(
    'contemporanea',
    description:
        'Explora el peso, el trabajo de suelo y la improvisación para '
        'ampliar tu vocabulario de movimiento.',
    instructorName: 'Mar Soler',
    durationMinutes: 75,
    nextSessionAt: DateTime(2026, 12, 11, 19),
  ),
  _detail(
    'kpop',
    description:
        'Aprende el estribillo de una coreografía y trabaja los '
        'cambios de formación y la precisión en grupo.',
    instructorName: 'Alex Kim',
    durationMinutes: 60,
    nextSessionAt: DateTime(2026, 12, 12, 11),
  ),
];
