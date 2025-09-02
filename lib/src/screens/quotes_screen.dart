import 'package:flutter/material.dart';
import 'package:flutter_blog_sample/src/providers/quote_provider.dart';
import 'package:flutter_blog_sample/src/widgets/quotes_card.dart';
import 'package:provider/provider.dart';
import '../widgets/loader.dart';
import '../widgets/error_view.dart';

class QuotesScreen extends StatelessWidget {
  const QuotesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<QuotesProvider>(
      builder: (context, quotesProvider, child) {
        if (quotesProvider.isLoading) return const Loader();
        if (quotesProvider.error != null)
          // ignore: curly_braces_in_flow_control_structures
          return ErrorView(message: quotesProvider.error!);
        return ListView.builder(
          padding: const EdgeInsets.all(8.0),
          itemCount: quotesProvider.quotes.length,
          itemBuilder: (context, index) {
            return QuoteCard(quote: quotesProvider.quotes[index]);
          },
        );
      },
    );
  }
}
