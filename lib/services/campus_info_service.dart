import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/campus_info_item.dart';

class CampusInfoService {
  Future<List<CampusInfoItem>> fetchCampusInfo() async {
    try {
      final uri =
          Uri.parse('https://jsonplaceholder.typicode.com/posts?_limit=8');
      final response =
          await http.get(uri).timeout(const Duration(seconds: 10));

      if (response.statusCode != 200) {
        throw Exception('Server returned status code ${response.statusCode}.');
      }

      final List<dynamic> decoded = jsonDecode(response.body) as List<dynamic>;
      return decoded
          .map((item) => CampusInfoItem.fromJson(item as Map<String, dynamic>))
          .toList();
    } on TimeoutException {
      throw Exception('Request timed out. Please try again.');
    } on FormatException {
      throw Exception('Invalid data format received from the server.');
    } on http.ClientException {
      throw Exception(
          'Network error or failed to reach the server. Please check your connection and try again.');
    } catch (e) {
      throw Exception('Failed to load campus info: $e');
    }
  }
}