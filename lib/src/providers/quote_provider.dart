import 'package:flutter/material.dart';
import '../models/quote.dart';
import '../services/quotes_service.dart';

class QuotesProvider with ChangeNotifier {
  final QuotesService _quotesService;
  List<Quote> _quotes = [];
  bool _isLoading = false;
  String? _error;

  List<Quote> get quotes => _quotes;
  bool get isLoading => _isLoading;
  String? get error => _error;

  QuotesProvider(this._quotesService) {
    fetchQuotes();
  }

  Future<void> fetchQuotes() async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      _quotes = await _quotesService.getQuotes();
    } catch (e) {
      _error = e.toString();
    }
    _isLoading = false;
    notifyListeners();
  }
}
