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

// const mockCourses = [
//   Course(
//     id: '0',
//     name: 'Salsa',
//     level: 'Principiante',
//     price: 18,
//     imageAsset: 'assets/images/salsa.jpg',
//   ),
//   Course(
//     id: '1',
//     name: 'Bachata',
//     level: 'Intermedio',
//     price: 18,
//     imageAsset: 'assets/images/bachata.jpg',
//   ),
//   Course(
//     id: '2',
//     name: 'Hip hop',
//     level: 'Principiante',
//     price: 16,
//     imageAsset: 'assets/images/hiphop.jpg',
//   ),
//   Course(
//     id: '3',
//     name: 'Ballet',
//     level: 'Principiante',
//     price: 20,
//     imageAsset: 'assets/images/ballet.jpg',
//   ),
//   Course(
//     id: '4',
//     name: 'Contemporánea',
//     level: 'Avanzado',
//     price: 22,
//     imageAsset: 'assets/images/contemporanea.jpg',
//   ),
//   Course(
//     id: '5',
//     name: 'K-pop',
//     level: 'Intermedio',
//     price: 18,
//     imageAsset: 'assets/images/kpop.jpg',
//   ),
// ];
