import '../models/course.dart';
import '../services/course_api_service.dart';

// Repository Pattern — Mahasiswa: Komang Kynan Tristan Amandio (2415051040)
class CourseRepository {
  final CourseApiService service;

  CourseRepository(this.service);

  Future<List<Course>> getCourses({bool simulateError = false}) {
    return service.getCourses(simulateError: simulateError);
  }

  Future<Course> createCourse(Course course) {
    return service.createCourse(course);
  }

  Future<void> updateCourse(int id, Course course) {
    return service.updateCourse(id, course);
  }

  Future<void> deleteCourse(int id) {
    return service.deleteCourse(id);
  }
}
