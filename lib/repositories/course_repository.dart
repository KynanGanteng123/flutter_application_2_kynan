import '../models/course.dart';
import '../services/course_data_source.dart';

// Repository Pattern — Mahasiswa: Komang Kynan Tristan Amandio (2415051040)
class CourseRepository {
  CourseRepository(this.dataSource);

  final CourseDataSource dataSource;

  Future<List<Course>> getCourses({bool simulateError = false}) =>
      dataSource.getCourses(simulateError: simulateError);

  Future<Course> createCourse(Course course) =>
      dataSource.createCourse(course);

  Future<void> updateCourse(int id, Course course) =>
      dataSource.updateCourse(id, course);

  Future<void> deleteCourse(int id) =>
      dataSource.deleteCourse(id);
}
