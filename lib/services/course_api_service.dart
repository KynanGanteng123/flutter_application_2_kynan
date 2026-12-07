import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../models/course.dart';
import 'course_data_source.dart';

const String apiUrl = 'https://jsonplaceholder.typicode.com/posts';

// Service Layer — Mahasiswa: Komang Kynan Tristan Amandio (2415051040)
class CourseApiService implements CourseDataSource {
  CourseApiService(this.baseUrl);

  final String baseUrl;

  @override
  Future<List<Course>> getCourses({bool simulateError = false}) async {
    debugPrint('=== MULAI REST API ===');
    final target = simulateError ? '$baseUrl-salah-404' : baseUrl;
    final response = await http.get(Uri.parse(target));
    debugPrint('HTTP Status Code: ${response.statusCode}');

    if (response.statusCode != 200) {
      throw Exception('Gagal mengambil course (HTTP ${response.statusCode})');
    }

    final List<dynamic> data = jsonDecode(response.body) as List<dynamic>;
    return data.map((item) {
      final post = item as Map<String, dynamic>;
      return Course(
        id: post['id'] as int?,
        code: 'API-${post['id']}',
        title: post['title'] as String? ?? 'Tanpa judul',
        credits: post['userId'] as int? ?? 2,
        status: 'planned',
      );
    }).toList();
  }

  @override
  Future<Course> createCourse(Course course) async {
    debugPrint('=== MEMBUAT COURSE BARU (HTTP POST) ===');
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(course.toJson()),
    );
    debugPrint('HTTP POST Status Code: ${response.statusCode}');

    if (response.statusCode == 200 || response.statusCode == 201) {
      final data = jsonDecode(response.body) as Map<String, dynamic>;
      return Course.fromJson(data);
    }
    throw Exception('Gagal membuat course (HTTP ${response.statusCode})');
  }

  @override
  Future<void> updateCourse(int id, Course course) async {
    debugPrint('=== MEMPERBARUI COURSE (HTTP PUT) ===');
    final response = await http.put(
      Uri.parse('$baseUrl/$id'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(course.toJson()),
    );
    debugPrint('HTTP PUT Status Code: ${response.statusCode}');

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('Gagal memperbarui course (HTTP ${response.statusCode})');
    }
  }

  @override
  Future<void> deleteCourse(int id) async {
    debugPrint('=== MENGHAPUS COURSE (HTTP DELETE) ===');
    final response = await http.delete(Uri.parse('$baseUrl/$id'));
    debugPrint('HTTP DELETE Status Code: ${response.statusCode}');

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw Exception('Gagal menghapus course (HTTP ${response.statusCode})');
    }
  }
}
