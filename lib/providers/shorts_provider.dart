import 'package:flutter/foundation.dart';
import '../models/video.dart';
import '../services/api_service.dart';

class ShortsProvider extends ChangeNotifier {
  final _api = ApiService();

  final List<Video> _shorts = [];
  bool _isLoading = false;
  bool _hasMore = true;
  int _currentPage = 1;
  static const _limit = 10;

  List<Video> get shorts => _shorts;
  bool get isLoading => _isLoading;
  bool get hasMore => _hasMore;

  ShortsProvider() {
    loadInitial();
  }

  Future<void> loadInitial() async {
    _shorts.clear();
    _currentPage = 1;
    _hasMore = true;
    await _fetchPage();
  }

  Future<void> loadMore() async {
    if (_isLoading || !_hasMore) return;
    await _fetchPage();
  }

  Future<void> _fetchPage() async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await _api.fetchVideos(
        isShort: true,
        sort: 'recent',
        page: _currentPage,
        limit: _limit,
      );
      _shorts.addAll(response.videos);
      _hasMore = _currentPage < response.totalPages;
      _currentPage++;
    } catch (_) {
      // silently fail; UI can show empty state
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
