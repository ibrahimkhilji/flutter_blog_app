import 'package:flutter/material.dart';
import 'package:flutter_blog_sample/src/services/post_service.dart';
import '../models/post.dart';

class PostsProvider with ChangeNotifier {
  final PostsService _postsService;
  List<Post> _allPosts = [];
  List<Post> _searchedPosts = [];
  bool _isSearching = false;
  bool _isLoading = false;
  String? _error;

  List<Post> get posts => _isSearching ? _searchedPosts : _allPosts;
  bool get isLoading => _isLoading;
  String? get error => _error;

  PostsProvider(this._postsService) {
    fetchPosts();
  }

  Future<void> fetchPosts() async {
    _isLoading = true;
    _isSearching = false;
    _error = null;
    notifyListeners();
    try {
      _allPosts = await _postsService.getPosts(limit: 20);
    } catch (e) {
      _error = e.toString();
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<void> searchPosts(String query) async {
    if (query.isEmpty) {
      _isSearching = false;
      notifyListeners();
      return;
    }
    _isLoading = true;
    _isSearching = true;
    _error = null;
    notifyListeners();
    try {
      _searchedPosts = await _postsService.searchPosts(query);
    } catch (e) {
      _error = e.toString();
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<void> addPost(Post post) async {
    try {
      final newPost = await _postsService.addPost(post);
      _allPosts.insert(0, newPost);
      notifyListeners();
    } catch (e) {
      _error = "Failed to add post: $e";
      notifyListeners();
    }
  }

  Future<void> updatePost(Post post) async {
    try {
      final updatedPost = await _postsService.updatePost(post);
      final index = _allPosts.indexWhere((p) => p.id == updatedPost.id);
      if (index != -1) {
        _allPosts[index] = updatedPost;
        notifyListeners();
      }
    } catch (e) {
      _error = "Failed to update post: $e";
      notifyListeners();
    }
  }

  Future<void> deletePost(int id) async {
    try {
      await _postsService.deletePost(id);
      _allPosts.removeWhere((p) => p.id == id);
      notifyListeners();
    } catch (e) {
      _error = "Failed to delete post: $e";
      notifyListeners();
    }
  }
}
