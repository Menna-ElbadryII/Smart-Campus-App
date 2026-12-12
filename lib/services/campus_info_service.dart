import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../models/campus_info_item.dart';

class CampusInfoService {
  Future<List<CampusInfoItem>> fetchCampusInfo({
    int year = 2026,
    String countryCode = 'EG',
  }) async {
    final uri = Uri.parse(
      'https://date.nager.at/api/v3/PublicHolidays/$year/$countryCode',
    );

    try {
      final response = await http
          .get(uri)
          .timeout(const Duration(seconds: 10));

      if (response.statusCode != 200) {
        throw Exception(
          'Failed to load campus updates (HTTP ${response.statusCode}).',
        );
      }

      final decoded = jsonDecode(response.body);
      if (decoded is! List) {
        throw Exception('Invalid response format from server.');
      }

      return List<CampusInfoItem>.generate(decoded.length, (index) {
        final entry = decoded[index];
        if (entry is! Map<String, dynamic>) {
          return CampusInfoItem(
            id: index + 1,
            title: 'Campus Update',
            body: entry.toString(),
          );
        }
        return CampusInfoItem.fromHolidayJson(entry, index: index);
      });
    } on SocketException {
      throw Exception(
        'No internet connection. Please check your network and try again.',
      );
    } on TimeoutException {
      throw Exception('Request timed out. Please try again.');
    } catch (e) {
      final msg = e.toString().toLowerCase();
      if (msg.contains('xmlhttprequest error') ||
          msg.contains('failed host lookup')) {
        throw Exception(
          'No internet connection. Please check your network and try again.',
        );
      }
      rethrow;
    }
  }
}