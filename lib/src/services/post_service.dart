import '../models/post.dart';
import 'api_service.dart';

class PostsService {
  final ApiService _apiService;
  PostsService(this._apiService);

  Future<List<Post>> getPosts({int limit = 20, int skip = 0}) async {
    final data = await _apiService.get('posts?limit=$limit&skip=$skip');
    return (data['posts'] as List).map((post) => Post.fromJson(post)).toList();
  }

  Future<List<Post>> searchPosts(String query) async {
    final data = await _apiService.get('posts/search?q=$query');
    return (data['posts'] as List).map((post) => Post.fromJson(post)).toList();
  }

  Future<Post> addPost(Post post) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return post.copyWith(id: DateTime.now().millisecondsSinceEpoch);
  }

  Future<Post> updatePost(Post post) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return post;
  }

  Future<void> deletePost(int id) async {
    await Future.delayed(const Duration(milliseconds: 500));
  }
}
