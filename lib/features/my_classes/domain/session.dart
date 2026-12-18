enum SessionStatus { enrolled, full, available }

class Session {
  const Session({
    required this.id,
    required this.courseName,
    required this.imageAsset,
    required this.startsAt,
    required this.studio,
    required this.status,
  });

  final String id;
  final String courseName;
  final String imageAsset;
  final DateTime startsAt;
  final String studio;
  final SessionStatus status;
}
