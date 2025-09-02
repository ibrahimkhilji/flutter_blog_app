import 'package:flutter/material.dart';
import 'package:flutter_blog_sample/src/widgets/quotes_card.dart';
import 'package:provider/provider.dart';
import '../providers/favorites_provider.dart';
import '../widgets/post_tile.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Favorites'),
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.article), text: 'Posts'),
              Tab(icon: Icon(Icons.format_quote), text: 'Quotes'),
            ],
          ),
        ),
        body: Consumer<FavoritesProvider>(
          builder: (context, favoritesProvider, child) {
            return TabBarView(
              children: [
                // Favorite Posts
                favoritesProvider.favoritePosts.isEmpty
                    ? const Center(child: Text('No favorite posts yet.'))
                    : ListView.builder(
                        padding: const EdgeInsets.all(8.0),
                        itemCount: favoritesProvider.favoritePosts.length,
                        itemBuilder: (context, index) {
                          return PostTile(
                            post: favoritesProvider.favoritePosts[index],
                          );
                        },
                      ),
                // Favorite Quotes
                favoritesProvider.favoriteQuotes.isEmpty
                    ? const Center(child: Text('No favorite quotes yet.'))
                    : ListView.builder(
                        padding: const EdgeInsets.all(8.0),
                        itemCount: favoritesProvider.favoriteQuotes.length,
                        itemBuilder: (context, index) {
                          return QuoteCard(
                            quote: favoritesProvider.favoriteQuotes[index],
                          );
                        },
                      ),
              ],
            );
          },
        ),
      ),
    );
  }
}
