import 'dart:async';
import 'package:flutter/material.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import '../../domain/repositories/news_repository.dart';
import '../../data/models/news_article.dart';

class NewsProvider extends ChangeNotifier {
  final NewsRepository _newsRepository;
  final Connectivity _connectivity;

  NewsProvider(this._newsRepository, {Connectivity? connectivity})
    : _connectivity = connectivity ?? Connectivity() {
    _initConnectivity();
  }

  List<NewsArticle> _articles = [];
  bool _isLoading = false;
  String? _errorMessage;
  bool _isGridView = false; // Default to List view
  bool _hasInternet = true;
  StreamSubscription<List<ConnectivityResult>>? _connectivitySubscription;

  List<NewsArticle> get articles => _articles;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isGridView => _isGridView;
  bool get hasInternet => _hasInternet;

  Future<void> fetchNews() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    if (!_hasInternet) {
      _isLoading = false;
      notifyListeners();
      return;
    }

    try {
      _articles = await _newsRepository.getTopHeadlines();
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void toggleViewMode() {
    _isGridView = !_isGridView;
    notifyListeners();
    notifyListeners();
  }

  Future<void> _initConnectivity() async {
    // Initial check
    final result = await _connectivity.checkConnectivity();
    _updateConnectionStatus(result);

    // Listen for changes
    _connectivitySubscription = _connectivity.onConnectivityChanged.listen(
      _updateConnectionStatus,
    );
  }

  void _updateConnectionStatus(List<ConnectivityResult> result) {
    // At least one connection type is available
    final hasConnection = !result.contains(ConnectivityResult.none);

    if (_hasInternet != hasConnection) {
      _hasInternet = hasConnection;
      notifyListeners();

      // Auto-reload if internet comes back and we have no articles
      if (_hasInternet && _articles.isEmpty) {
        fetchNews();
      }
    }
  }

  @override
  void dispose() {
    _connectivitySubscription?.cancel();
    super.dispose();
  }
}
