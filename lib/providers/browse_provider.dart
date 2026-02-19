import 'package:flutter/foundation.dart';
import '../models/video.dart';
import '../services/api_service.dart';

class BrowseProvider extends ChangeNotifier {
  final _api = ApiService();

  final List<Video> _videos = [];
  bool _isLoading = false;
  bool _hasMore = true;
  int _currentPage = 1;
  String _currentSort = 'recent';
  String? _currentCategoryId;
  static const _limit = 12;

  List<Video> get videos => _videos;
  bool get isLoading => _isLoading;
  bool get hasMore => _hasMore;
  String get currentSort => _currentSort;
  String? get currentCategoryId => _currentCategoryId;

  BrowseProvider() {
    _loadPage();
  }

  Future<void> _reset() async {
    _videos.clear();
    _currentPage = 1;
    _hasMore = true;
    await _loadPage();
  }

  Future<void> nextPage() async {
    if (_isLoading || !_hasMore) return;
    await _loadPage();
  }

  Future<void> setSort(String sort) async {
    if (_currentSort == sort) return;
    _currentSort = sort;
    await _reset();
  }

  Future<void> setCategory(String? categoryId) async {
    if (_currentCategoryId == categoryId) return;
    _currentCategoryId = categoryId;
    await _reset();
  }

  Future<void> _loadPage() async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await _api.fetchVideos(
        isShort: false,
        sort: _currentSort,
        page: _currentPage,
        limit: _limit,
        categoryId: _currentCategoryId,
      );
      _videos.addAll(response.videos);
      _hasMore = _currentPage < response.totalPages;
      _currentPage++;
    } catch (_) {
      // mantener lista previa en caso de error
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
