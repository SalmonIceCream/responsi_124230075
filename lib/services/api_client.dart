import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiClient {
  static const _baseUrl = 'https://kitsu.io/api/edge/anime/?page[limit]=20&page[offset]=0';

  Future<List<Map<String, dynamic>>> getList(String path) async {
    final res = await http.get(Uri.parse('$_baseUrl/$path'));
    if (res.statusCode != 200) {
      throw Exception('Gagal memuat data (${res.statusCode})');
    }
    return List<Map<String, dynamic>>.from(jsonDecode(res.body) as List);
  }

  Future<Map<String, dynamic>> getMap(String path) async {
    final res = await http.get(Uri.parse('$_baseUrl/$path'));
    if (res.statusCode != 200) {
      throw Exception('Gagal memuat data (${res.statusCode})');
    }
    final decoded = jsonDecode(res.body);
    if (decoded is List) {
      return Map<String, dynamic>.from(decoded.first as Map);
    }
    return Map<String, dynamic>.from(decoded as Map);
  }
}
