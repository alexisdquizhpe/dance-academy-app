class Course {
  const Course({
    required this.id,
    required this.imageAsset,
    required this.level,
    required this.name,
    required this.price,
  });

  final String id;
  final String name;
  final String level;
  final int price;
  final String imageAsset;
}
