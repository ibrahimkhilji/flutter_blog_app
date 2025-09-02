import '../models/quote.dart';
import 'api_service.dart';

class QuotesService {
  final ApiService _apiService;

  QuotesService(this._apiService);

  Future<List<Quote>> getQuotes({int limit = 20, int skip = 0}) async {
    final data = await _apiService.get('quotes?limit=$limit&skip=$skip');
    return (data['quotes'] as List)
        .map((quote) => Quote.fromJson(quote))
        .toList();
  }

  Future<Quote> getRandomQuote() async {
    final data = await _apiService.get('quotes/random');
    return Quote.fromJson(data);
  }
}
