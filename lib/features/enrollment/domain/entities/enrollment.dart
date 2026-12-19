class Enrollment {
  const Enrollment({
    required this.id,
    required this.courseId,
    required this.courseName,
    required this.startsAt,
    required this.studio,
    required this.seats,
  });

  final String id;
  final String courseId;
  final String courseName;
  final DateTime startsAt;
  // Sala
  final String studio;
  // plazas
  final int seats;
}
