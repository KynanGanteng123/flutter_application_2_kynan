import '../models/course.dart';

// Kontrak Data Source — Mahasiswa: Komang Kynan Tristan Amandio (2415051040)
abstract class CourseDataSource {
  Future<List<Course>> getCourses({bool simulateError = false});
  Future<Course> createCourse(Course course);
  Future<void> updateCourse(int id, Course course);
  Future<void> deleteCourse(int id);
}
