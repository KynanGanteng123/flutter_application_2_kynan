import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../models/course.dart';

const String apiUrl = 'https://jsonplaceholder.typicode.com/posts';

// Service Layer — Mahasiswa: Komang Kynan Tristan Amandio (2415051040)
class CourseApiService {
  CourseApiService(this.baseUrl);

  final String baseUrl;

  Future<List<Course>> getCourses() async {
    debugPrint('=== MULAI REST API ===');
    final response = await http.get(Uri.parse(baseUrl));
    debugPrint('HTTP Status Code: ${response.statusCode}');

    if (response.statusCode != 200) {
      throw Exception('Gagal mengambil course (HTTP ${response.statusCode})');
    }

    final List<dynamic> data = jsonDecode(response.body) as List<dynamic>;
    final courses = data.map((item) {
      final post = item as Map<String, dynamic>;
      return Course(
        id: post['id'] as int?,
        code: 'API-${post['id']}',
        title: post['title'] as String? ?? 'Tanpa judul',
        credits: post['userId'] as int? ?? 2,
        status: 'planned',
      );
    }).toList();

    debugPrint('Jumlah item: ${courses.length}');
    return courses;
  }
}
