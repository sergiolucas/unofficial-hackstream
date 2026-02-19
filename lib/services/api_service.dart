import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/video.dart';

class ApiService {
  static const _base = 'https://hackstream.io/api';

  Future<VideoListResponse> fetchVideos({
    String q = '',
    bool isShort = false,
    String sort = 'recent',
    int page = 1,
    int limit = 12,
    String? categoryId,
  }) async {
    final params = <String, String>{
      'q': q,
      'isShort': isShort.toString(),
      'sort': sort,
      'page': page.toString(),
      'limit': limit.toString(),
    };
    if (categoryId != null && categoryId.isNotEmpty) {
      params['categoryId'] = categoryId;
    }

    final uri = Uri.parse('$_base/search').replace(queryParameters: params);
    final response = await http.get(uri, headers: {'Accept': 'application/json'});

    if (response.statusCode != 200) {
      throw Exception('API error: ${response.statusCode}');
    }

    final json = jsonDecode(response.body) as Map<String, dynamic>;
    return VideoListResponse.fromJson(json);
  }

  Future<List<Video>> searchAdvanced(String q) async {
    if (q.trim().isEmpty) return [];

    final uri = Uri.parse('$_base/search/advanced')
        .replace(queryParameters: {'q': q});
    final response = await http.get(uri, headers: {'Accept': 'application/json'});

    if (response.statusCode != 200) {
      throw Exception('API error: ${response.statusCode}');
    }

    final json = jsonDecode(response.body) as Map<String, dynamic>;
    final results = json['results'] as List<dynamic>? ?? [];
    return results
        .map((r) => Video.fromJson(r['video'] as Map<String, dynamic>))
        .toList();
  }
}
