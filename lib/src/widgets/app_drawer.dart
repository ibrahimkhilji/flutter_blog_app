import 'package:flutter/material.dart';
import 'package:flutter_blog_sample/src/screens/favourite_screen.dart';
import 'package:flutter_blog_sample/src/screens/new_post_screen.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: <Widget>[
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.redAccent),
            child: Text(
              'Daily Stories',
              style: TextStyle(color: Colors.white, fontSize: 24),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Home'),
            onTap: () {
              Navigator.of(context).pop(); // Close the drawer
            },
          ),
          ListTile(
            leading: const Icon(Icons.favorite),
            title: const Text('Favorites'),
            onTap: () {
              Navigator.of(context).pop(); // Close drawer first
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const FavoritesScreen()),
              );
            },
          ),
          ListTile(
            // New section for "My Posts"
            leading: const Icon(Icons.edit_document),
            title: const Text('My Posts'),
            onTap: () {
              Navigator.of(context).pop(); // Close drawer first
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (_) => const MyPostsScreen()));
            },
          ),
        ],
      ),
    );
  }
}
