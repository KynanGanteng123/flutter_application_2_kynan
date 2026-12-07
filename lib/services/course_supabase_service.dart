import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/course.dart';
import 'course_data_source.dart';

// Supabase Data Source — Mahasiswa: Komang Kynan Tristan Amandio (2415051040)
class CourseSupabaseService implements CourseDataSource {
  final SupabaseClient supabase = Supabase.instance.client;

  @override
  Future<List<Course>> getCourses({bool simulateError = false}) async {
    final table = simulateError ? 'courses_tidak_ada' : 'courses';
    final data = await supabase.from(table).select().order('id');
    return (data as List<dynamic>)
        .map((e) => Course.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  // Stub sementara untuk Tahap 12 sebelum diimplementasikan di Tahap 13-15
  @override
  Future<Course> createCourse(Course course) => throw UnimplementedError();

  @override
  Future<void> updateCourse(int id, Course course) => throw UnimplementedError();

  @override
  Future<void> deleteCourse(int id) => throw UnimplementedError();
}
