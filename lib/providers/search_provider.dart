import 'dart:async';
import 'package:flutter/foundation.dart';
import '../models/video.dart';
import '../services/api_service.dart';

class SearchProvider extends ChangeNotifier {
  final _api = ApiService();

  String _query = '';
  List<Video> _results = [];
  bool _isLoading = false;
  Timer? _debounce;

  String get query => _query;
  List<Video> get results => _results;
  bool get isLoading => _isLoading;

  void search(String q) {
    _query = q;
    _debounce?.cancel();

    if (q.trim().isEmpty) {
      _results = [];
      _isLoading = false;
      notifyListeners();
      return;
    }

    _isLoading = true;
    notifyListeners();

    _debounce = Timer(const Duration(milliseconds: 400), () => _doSearch(q));
  }

  Future<void> _doSearch(String q) async {
    try {
      final videos = await _api.searchAdvanced(q);
      if (_query == q) _results = videos;
    } catch (_) {
      if (_query == q) _results = [];
    } finally {
      if (_query == q) {
        _isLoading = false;
        notifyListeners();
      }
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }
}
