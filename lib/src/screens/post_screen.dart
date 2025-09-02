import 'package:flutter/material.dart';
import 'package:flutter_blog_sample/src/providers/post_provider.dart';
import 'package:provider/provider.dart';
import '../widgets/post_tile.dart';
import '../widgets/loader.dart';
import '../widgets/error_view.dart';

class PostsScreen extends StatelessWidget {
  const PostsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<PostsProvider>(
      builder: (context, postsProvider, child) {
        if (postsProvider.isLoading && postsProvider.posts.isEmpty) {
          return const Loader();
        }
        if (postsProvider.error != null) {
          return ErrorView(message: postsProvider.error!);
        }
        return RefreshIndicator(
          onRefresh: () => postsProvider.fetchPosts(),
          child: ListView.builder(
            padding: const EdgeInsets.all(8.0),
            itemCount: postsProvider.posts.length,
            itemBuilder: (context, index) {
              return PostTile(post: postsProvider.posts[index]);
            },
          ),
        );
      },
    );
  }
}
