import 'package:flutter/foundation.dart';

import '../models/favorite_model.dart';

class FavoritesProvider extends ChangeNotifier {
  final Map<String, FavoriteModel> _favorites = {};
  Map<String, FavoriteModel> get favorites => Map.unmodifiable(_favorites);
  bool isFavorite(String petId) => _favorites.containsKey(petId);
  void toggleFavorite(String petId) {
    if (_favorites.containsKey(petId)) {
      _favorites.remove(petId);
    } else {
      _favorites[petId] = FavoriteModel(petId: petId, savedAt: DateTime.now());
    }
    notifyListeners();
  }

  void addFavorite(String petId) {
    if (_favorites.containsKey(petId)) return;
    _favorites[petId] = FavoriteModel(petId: petId, savedAt: DateTime.now());
    notifyListeners();
  }

  void removeFavorite(String petId) {
    if (_favorites.remove(petId) != null) notifyListeners();
  }

  void clear() {
    if (_favorites.isEmpty) return;
    _favorites.clear();
    notifyListeners();
  }

  void clearFavorites() {
  _favorites.clear();
  notifyListeners();
}
}
