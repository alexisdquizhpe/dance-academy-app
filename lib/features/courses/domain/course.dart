class Course {
  const Course({
    required this.imageAsset,
    required this.level,
    required this.name,
    required this.price,
  });

  final String name;
  final String level;
  final int price;
  final String imageAsset;
}

const mockCourses = [
  Course(
    name: 'Salsa',
    level: 'Principiante',
    price: 18,
    imageAsset: 'assets/images/salsa.jpg',
  ),
  Course(
    name: 'Bachata',
    level: 'Intermedio',
    price: 18,
    imageAsset: 'assets/images/bachata.jpg',
  ),
  Course(
    name: 'Hip hop',
    level: 'Principiante',
    price: 16,
    imageAsset: 'assets/images/hiphop.jpg',
  ),
  Course(
    name: 'Ballet',
    level: 'Principiante',
    price: 20,
    imageAsset: 'assets/images/ballet.jpg',
  ),
  Course(
    name: 'Contemporánea',
    level: 'Avanzado',
    price: 22,
    imageAsset: 'assets/images/contemporanea.jpg',
  ),
  Course(
    name: 'K-pop',
    level: 'Intermedio',
    price: 18,
    imageAsset: 'assets/images/kpop.jpg',
  ),
];
