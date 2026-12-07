import 'package:flutter/foundation.dart';
import '../models/course.dart';
import '../repositories/course_repository.dart';

// Provider Layer dengan Error Handling & Guard — Komang Kynan Tristan Amandio (2415051040)
class CourseProvider extends ChangeNotifier {
  final CourseRepository repository;

  CourseProvider(this.repository);

  List<Course> courses = [];
  bool isLoading = false;
  bool isSaving = false;
  String? error;
  final Set<String> favorites = {};

  int get favoriteCount => favorites.length;

  List<Course> get favoriteCourses =>
      courses.where((c) => favorites.contains(c.code)).toList();

  bool isFavorite(String code) => favorites.contains(code);

  String _formatError(Object e) {
    final raw = e.toString();
    if (raw.contains('SocketException') || raw.contains('ClientException')) {
      return 'Koneksi jaringan bermasalah. Periksa internet Anda dan coba lagi.';
    }
    return 'Gagal memproses data: $raw';
  }

  Future<void> loadCourses({bool simulateError = false}) async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      courses = await repository.getCourses(simulateError: simulateError);
    } catch (e) {
      error = _formatError(e);
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> createCourse(Course course) async {
    isSaving = true;
    notifyListeners();
    try {
      await repository.createCourse(course);
      await loadCourses();
      return true;
    } catch (e) {
      error = _formatError(e);
      return false;
    } finally {
      isSaving = false;
      notifyListeners();
    }
  }

  Future<bool> updateCourse(int id, Course course) async {
    isSaving = true;
    notifyListeners();
    try {
      await repository.updateCourse(id, course);
      await loadCourses();
      return true;
    } catch (e) {
      error = _formatError(e);
      return false;
    } finally {
      isSaving = false;
      notifyListeners();
    }
  }

  Future<bool> deleteCourse(Course course) async {
    isSaving = true;
    notifyListeners();
    try {
      await repository.deleteCourse(course.id ?? 1);
      favorites.remove(course.code);
      await loadCourses();
      return true;
    } catch (e) {
      error = _formatError(e);
      return false;
    } finally {
      isSaving = false;
      notifyListeners();
    }
  }

  void toggleFavorite(String code) {
    if (favorites.contains(code)) {
      favorites.remove(code);
    } else {
      favorites.add(code);
    }
    notifyListeners();
  }
}
