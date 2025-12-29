import 'dart:convert';

import 'package:core/network/api_exceptions.dart';
import 'package:http/http.dart' as http;

class ApiClient {
  final http.Client _client;
  ApiClient(this._client);

  Future<Map<String, dynamic>> post(
    String url, {
    required Map<String, dynamic> body,
    Map<String, String>? headers,
  }) async {
    final response = await _client.post(
      Uri.parse(url),
      headers: {'Content-Type': 'application/json', ...?headers},
      body: jsonEncode(body),
    );

    return _handleResposse(response);
  }

  Map<String, dynamic> _handleResposse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return jsonDecode(response.body) as Map<String, dynamic>;
    } else {
      throw ApiExceptions(
        message: response.body,
        statusCode: response.statusCode,
      );
    }
  }
}
