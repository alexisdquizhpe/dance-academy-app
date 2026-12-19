abstract interface class EnrollmentRepository {
  /// Reserva [seats] plazas en el curso. Lanza una excepción si falla.
  Future<void> enroll({required String courseId, required int seats});
}
