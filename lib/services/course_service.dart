import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import '../models/course.dart';

// Service Data Source — Mahasiswa: Komang Kynan Tristan Amandio (2415051040)
class CourseService {
  Future<List<Course>> loadCourses({bool simulateError = false}) async {
    final path = simulateError
        ? 'assets/data/wrong_path.json'
        : 'assets/data/student_data.json';
    final jsonString = await rootBundle.loadString(path);
    final data = jsonDecode(jsonString) as Map<String, dynamic>;
    final list = data['courses'] as List<dynamic>;
    return list
        .map((e) => Course.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
