import '../models/course.dart';
import '../services/course_service.dart';

// Repository Pattern — Mahasiswa: Komang Kynan Tristan Amandio (2415051040)
class CourseRepository {
  final CourseService service;

  CourseRepository(this.service);

  Future<List<Course>> getCourses({bool simulateError = false}) {
    return service.loadCourses(simulateError: simulateError);
  }
}
