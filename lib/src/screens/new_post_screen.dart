import 'package:flutter/material.dart';
import 'package:flutter_blog_sample/src/providers/new_post_provider.dart';
import 'package:provider/provider.dart';
import '../screens/post_detail_screen.dart';

class MyPostsScreen extends StatelessWidget {
  const MyPostsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Use a Consumer widget to listen for changes in NewPostsProvider
    return Consumer<NewPostsProvider>(
      builder: (context, newPostsProvider, child) {
        return Scaffold(
          appBar: AppBar(title: const Text('My Posts')),
          body: newPostsProvider.newPosts.isEmpty
              ? const Center(child: Text('You have not created any posts yet.'))
              : ListView.builder(
                  padding: const EdgeInsets.all(8.0),
                  itemCount: newPostsProvider.newPosts.length,
                  itemBuilder: (context, index) {
                    final post = newPostsProvider.newPosts[index];
                    return Card(
                      color: Theme.of(context).colorScheme.surface,
                      margin: const EdgeInsets.symmetric(vertical: 8.0),
                      child: ListTile(
                        title: Text(
                          post.title,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        subtitle: Text(
                          post.body,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        onTap: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => PostDetailScreen(post: post),
                            ),
                          );
                        },
                        trailing: IconButton(
                          icon: const Icon(
                            Icons.delete_outline,
                            color: Colors.grey,
                          ),
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (ctx) => AlertDialog(
                                title: const Text('Delete Post'),
                                content: const Text(
                                  'Are you sure you want to delete this post?',
                                ),
                                actions: [
                                  TextButton(
                                    child: const Text('Cancel'),
                                    onPressed: () => Navigator.of(ctx).pop(),
                                  ),
                                  TextButton(
                                    child: const Text('Delete'),
                                    onPressed: () {
                                      newPostsProvider.deletePost(post.id);
                                      Navigator.of(ctx).pop();
                                    },
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                    );
                  },
                ),
        );
      },
    );
  }
}
