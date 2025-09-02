import 'package:flutter/material.dart';
import 'package:flutter_blog_sample/src/screens/post_screen.dart';
import 'package:flutter_blog_sample/src/widgets/app_drawer.dart';
import 'search_screen.dart';
import 'quotes_screen.dart';
import 'post_edit_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  final List<Widget> _screens = [
    const PostsScreen(),
    const SearchScreen(),
    const QuotesScreen(),
  ];
  final List<String> _titles = ['Daily Stories', 'Search', 'Quotes'];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_titles[_selectedIndex])),
      drawer: const AppDrawer(),
      body: IndexedStack(index: _selectedIndex, children: _screens),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.of(
            context,
          ).push(MaterialPageRoute(builder: (_) => const PostEditScreen()));
        },
        backgroundColor: Colors.redAccent,
        shape: const CircleBorder(),
        child: const Icon(Icons.add, color: Colors.white),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        shape: const CircularNotchedRectangle(),
        notchMargin: 8.0,
        color: Theme.of(context).colorScheme.surface,
        child: SizedBox(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              _buildNavItem(icon: Icons.home, index: 0),
              _buildNavItem(icon: Icons.search, index: 1),
              const SizedBox(width: 40),
              _buildNavItem(icon: Icons.format_quote, index: 2),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem({required IconData icon, required int index}) {
    return IconButton(
      icon: Icon(
        icon,
        color: _selectedIndex == index ? Colors.white : Colors.grey,
      ),
      onPressed: () => _onItemTapped(index),
    );
  }
}
