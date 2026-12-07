import 'package:flutter/foundation.dart';
import '../models/course.dart';
import '../repositories/course_repository.dart';

/*
 * Catatan Debugging State Management (Tahap 15):
 * - Kasus A: Jika notifyListeners() dihapus, data berubah tetapi UI tidak rebuild.
 * - Kasus B: Memanggil context.read/watch di atas ChangeNotifierProvider memicu ProviderNotFoundException.
 * - Kasus C: Error pada CourseService ditangkap try-catch dan disimpan di `error` untuk UI error state.
 * - Kasus D: Sebelum setState() setelah proses async, periksa `if (!mounted) return;` pada StatefulWidget.
 */
class CourseProvider extends ChangeNotifier {
  final CourseRepository repository;

  CourseProvider(this.repository);

  List<Course> courses = [];
  bool isLoading = false;
  String? error;
  final Set<String> favorites = {};

  int get favoriteCount => favorites.length;

  List<Course> get favoriteCourses =>
      courses.where((c) => favorites.contains(c.code)).toList();

  bool isFavorite(String code) => favorites.contains(code);

  Future<void> loadCourses({bool simulateError = false}) async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      courses = await repository.getCourses(simulateError: simulateError);
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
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
