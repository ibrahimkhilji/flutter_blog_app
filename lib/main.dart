import 'package:flutter/material.dart';
import 'package:flutter_blog_sample/src/providers/favorites_provider.dart';
import 'package:flutter_blog_sample/src/providers/new_post_provider.dart';
import 'package:flutter_blog_sample/src/providers/post_provider.dart';
import 'package:flutter_blog_sample/src/providers/quote_provider.dart';
import 'package:flutter_blog_sample/src/services/api_service.dart';
import 'package:flutter_blog_sample/src/services/post_service.dart';
import 'package:flutter_blog_sample/src/services/quotes_service.dart';
import 'package:provider/provider.dart';
import 'package:device_preview/device_preview.dart';
import 'app.dart';

void main() {
  runApp(
    DevicePreview(
      enabled: false,
      builder: (context) => MultiProvider(
        providers: [
          Provider<ApiService>(create: (_) => ApiService()),
          ChangeNotifierProvider(create: (_) => FavoritesProvider()),
          ChangeNotifierProvider(create: (_) => NewPostsProvider()),
          ChangeNotifierProvider<PostsProvider>(
            create: (context) =>
                PostsProvider(PostsService(context.read<ApiService>())),
          ),
          ChangeNotifierProvider<QuotesProvider>(
            create: (context) =>
                QuotesProvider(QuotesService(context.read<ApiService>())),
          ),
        ],
        child: const App(),
      ),
    ),
  );
}
