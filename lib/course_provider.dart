import 'package:flutter/foundation.dart';
import 'models/course.dart';
import 'repositories/course_repository.dart';

// Mahasiswa: Komang Kynan Tristan Amandio (2415051040)
class CourseProvider extends ChangeNotifier {
  final CourseRepository repository;

  CourseProvider(this.repository);

  final Set<String> favorites = {};

  int get favoriteCount => favorites.length;

  bool isFavorite(String code) => favorites.contains(code);

  Future<List<Course>> fetchCoursesFromRepository() {
    return repository.getCourses();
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
