import 'package:flutter/foundation.dart';

// Mahasiswa: Komang Kynan Tristan Amandio (2415051040)
class CourseProvider extends ChangeNotifier {
  final Set<String> favorites = {};

  int get favoriteCount => favorites.length;

  bool isFavorite(String code) => favorites.contains(code);

  void toggleFavorite(String code) {
    if (favorites.contains(code)) {
      favorites.remove(code);
    } else {
      favorites.add(code);
    }
    notifyListeners();
  }
}
