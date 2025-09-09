import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class ApiService {
  final String apiUrl;

  ApiService({required this.apiUrl});

  final baseUrl = dotenv.env['API_BASE_URL'] ?? 'https://api.github.com';
  // final headers = {
  //   'User-Agent': 'FlutterApp',
  //   'Accept': 'application/vnd.github+json',
  //   'X-GitHub-Api-Version': '2022-11-28',
  // };

  Future<dynamic> fetchSampleData() async {
    try {
      final url = Uri.parse(baseUrl + apiUrl);
      final response = await http
          .get(url)
          .timeout(const Duration(seconds: 10)); // ⏱ Timeout

      if (response.statusCode == 200) {
        try {
          return jsonDecode(response.body);
        } catch (e) {
          throw FormatException('Invalid JSON format');
        }
      } else if (response.statusCode == 404) {
        throw Exception('Data not found (404)');
      } else if (response.statusCode == 500) {
        throw Exception('Server error (500)');
      } else {
        throw Exception('Unexpected error: ${response.statusCode}');
      }
    } on SocketException {
      throw Exception('No Internet connection');
    } on TimeoutException {
      throw Exception('Request timed out');
    } on FormatException catch (e) {
      throw Exception('Data format error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }

  Future<dynamic> fetchPaginationData({int page = 1, int perPage = 10}) async {
    try {
      final url = Uri.parse('$baseUrl$apiUrl?&per_page=$perPage&page=$page');
      print(url);
      final response = await http
          .get(url)
          .timeout(const Duration(seconds: 100));

      print("Status Code: ${response.statusCode}");
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else if (response.statusCode == 404) {
        throw Exception('Data not found (404)');
      } else if (response.statusCode == 500) {
        throw Exception('Server error (500)');
      } else {
        throw Exception('Unexpected error: ${response.statusCode}');
      }
    } on SocketException {
      throw Exception('No Internet connection');
    } on TimeoutException {
      throw Exception('Request timed out');
    } on FormatException catch (e) {
      throw Exception('Data format error: ${e.message}');
    } catch (e) {
      throw Exception('Unexpected error: $e');
    }
  }
}
