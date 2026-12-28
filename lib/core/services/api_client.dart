import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;


import '../utils/api_constants.dart';

class ApiClient {
  ApiClient({
    this.timeout = const Duration(seconds: 15),
    http.Client Function()? createClient,
  }) : _createClient = createClient ?? http.Client.new;

  final Duration timeout;
  final http.Client Function() _createClient;

  Future<Map<String, dynamic>?> get({
    required String baseUrl,
    required String endpoint,
  }) =>
      _send(() => http.Request('GET', Uri.parse(baseUrl + endpoint)));

  Future<Map<String, dynamic>?> postForm({
    required String endpoint,
    required Map<String, String> fields,
  }) =>
      _send(() => http.MultipartRequest(
            'POST',
            Uri.parse(ApiConstants.baseUrl + endpoint),
          )..fields.addAll(fields));

  Future<Map<String, dynamic>?> _send(
    http.BaseRequest Function() buildRequest,
  ) async {
    http.Client? client;
    var operation = 'HTTP request';
    try {
      final request = buildRequest()..followRedirects = false;
      operation = '${request.method} ${request.url.path}';
      client = _createClient();
      final response = await client
          .send(request)
          .then(http.Response.fromStream)
          .timeout(timeout);

      if (response.statusCode < 200 || response.statusCode >= 300) {
        debugPrint('$operation HTTP ${response.statusCode}');
        return null;
      }

      final data = jsonDecode(utf8.decode(response.bodyBytes));
      if (data is Map<String, dynamic>) return data;
      debugPrint('$operation unexpected response structure');
    } on TimeoutException {
      debugPrint('$operation timed out');
    } on FormatException {
      debugPrint('$operation invalid response');
    } catch (error) {
      debugPrint('$operation failed: ${error.runtimeType}');
    } finally {
      client?.close();
    }
    return null;
  }
}
