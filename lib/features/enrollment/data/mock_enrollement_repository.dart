import 'package:dance_app/features/courses/domain/repositories/course_repository.dart';
import 'package:dance_app/features/enrollment/domain/entities/enrollment.dart';
import 'package:dance_app/features/enrollment/domain/repositories/enrollment_repository.dart';

class MockEnrollmentRepository implements EnrollmentRepository {
  const MockEnrollmentRepository({this.shouldFail = false});

  /// Ponlo en true para probar el error al confirmar.
  final bool shouldFail;

  // @override
  // Future<Enrollment> enroll({required String courseId, required int seats}) async {
  //   // TODO: implement enroll
  //   throw UnimplementedError();
  // }

  @override
  Future<void> enroll({required String courseId, required int seats}) {
    // TODO: implement enroll
    throw UnimplementedError();
  }
}
