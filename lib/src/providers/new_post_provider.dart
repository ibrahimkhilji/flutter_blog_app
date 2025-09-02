import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/post.dart';

class NewPostsProvider with ChangeNotifier {
  List<Post> _newPosts = [];

  List<Post> get newPosts => _newPosts;

  NewPostsProvider() {
    _loadNewPosts();
  }

  // Loads posts from device storage when the app starts
  Future<void> _loadNewPosts() async {
    final prefs = await SharedPreferences.getInstance();
    final postStrings = prefs.getStringList('newPosts') ?? [];
    _newPosts = postStrings.map((s) => Post.fromJsonString(s)).toList();
    notifyListeners();
  }

  // Saves the current list of posts to device storage
  Future<void> _saveNewPosts() async {
    final prefs = await SharedPreferences.getInstance();
    final postStrings = _newPosts.map((p) => p.toJson()).toList();
    await prefs.setStringList('newPosts', postStrings);
  }

  // Adds a new post, saves it, and notifies the UI to update
  void addPost(Post post) {
    _newPosts.insert(0, post); // Add to the in-memory list
    _saveNewPosts(); // Save the updated list to storage
    notifyListeners(); // Tell the UI to refresh
  }

  // Deletes a post, saves the change, and notifies the UI
  void deletePost(int id) {
    _newPosts.removeWhere((p) => p.id == id);
    _saveNewPosts();
    notifyListeners();
  }
}
