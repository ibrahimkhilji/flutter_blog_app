import 'package:flutter/material.dart';
import 'package:flutter_blog_sample/src/providers/post_provider.dart';
import 'package:provider/provider.dart';
import '../widgets/post_tile.dart';
import '../widgets/loader.dart';
import '../widgets/error_view.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _performSearch() {
    Provider.of<PostsProvider>(
      context,
      listen: false,
    ).searchPosts(_searchController.text);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: TextField(
            controller: _searchController,
            decoration: InputDecoration(
              hintText: 'Search stories...',
              border: const OutlineInputBorder(),
              suffixIcon: IconButton(
                icon: const Icon(Icons.search),
                onPressed: _performSearch,
              ),
            ),
            onSubmitted: (_) => _performSearch(),
          ),
        ),
        Expanded(
          child: Consumer<PostsProvider>(
            builder: (context, postsProvider, child) {
              if (postsProvider.isLoading) return const Loader();
              if (postsProvider.error != null)
                // ignore: curly_braces_in_flow_control_structures
                return ErrorView(message: postsProvider.error!);
              return ListView.builder(
                itemCount: postsProvider.posts.length,
                itemBuilder: (context, index) {
                  return PostTile(post: postsProvider.posts[index]);
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
