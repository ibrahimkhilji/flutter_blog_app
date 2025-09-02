import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/post.dart';
import '../models/quote.dart';

class FavoritesProvider with ChangeNotifier {
  List<Post> _favoritePosts = [];
  List<Quote> _favoriteQuotes = [];

  List<Post> get favoritePosts => _favoritePosts;
  List<Quote> get favoriteQuotes => _favoriteQuotes;

  FavoritesProvider() {
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final postStrings = prefs.getStringList('favoritePosts') ?? [];
    _favoritePosts = postStrings.map((s) => Post.fromJsonString(s)).toList();

    final quoteStrings = prefs.getStringList('favoriteQuotes') ?? [];
    _favoriteQuotes = quoteStrings.map((s) => Quote.fromJsonString(s)).toList();
    notifyListeners();
  }

  Future<void> _saveFavorites() async {
    final prefs = await SharedPreferences.getInstance();
    final postStrings = _favoritePosts.map((p) => p.toJson()).toList();
    await prefs.setStringList('favoritePosts', postStrings);

    final quoteStrings = _favoriteQuotes.map((q) => q.toJson()).toList();
    await prefs.setStringList('favoriteQuotes', quoteStrings);
  }

  bool isFavoritePost(Post post) {
    return _favoritePosts.any((p) => p.id == post.id);
  }

  bool isFavoriteQuote(Quote quote) {
    return _favoriteQuotes.any((q) => q.id == quote.id);
  }

  void togglePostFavorite(Post post) {
    if (isFavoritePost(post)) {
      _favoritePosts.removeWhere((p) => p.id == post.id);
    } else {
      _favoritePosts.add(post);
    }
    _saveFavorites();
    notifyListeners();
  }

  void toggleQuoteFavorite(Quote quote) {
    if (isFavoriteQuote(quote)) {
      _favoriteQuotes.removeWhere((q) => q.id == quote.id);
    } else {
      _favoriteQuotes.add(quote);
    }
    _saveFavorites();
    notifyListeners();
  }
}
