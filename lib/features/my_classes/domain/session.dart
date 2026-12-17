class Session {
  const Session({
    required this.courseName,
    required this.imageAsset,
    required this.startsAt,
    required this.studio,
    required this.status,
  });

  final String courseName;
  final String imageAsset;
  final DateTime startsAt;
  final String studio;
  final StatusSession status;
}

enum StatusSession { enrolled, full, available }
