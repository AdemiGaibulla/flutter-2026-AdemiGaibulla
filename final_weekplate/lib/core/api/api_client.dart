import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../errors/api_exception.dart';

class ApiClient {
  final http.Client _client;
  final String baseUrl;

  ApiClient({
    required this.baseUrl,
    http.Client? client,
  }) : _client = client ?? http.Client();

  Future<dynamic> get(
      String path, {
        Map<String, String>? headers,
      }) async {
    return _send(() {
      return _client.get(
        Uri.parse('$baseUrl$path'),
        headers: headers,
      );
    });
  }

  Future<dynamic> post(
      String path, {
        Object? body,
        Map<String, String>? headers,
      }) async {
    Map<String, String> requestHeaders = {
      'Content-Type': 'application/json',
    };

    if (headers != null) {
      requestHeaders.addAll(headers);
    }

    return _send(() {
      return _client.post(
        Uri.parse('$baseUrl$path'),
        headers: requestHeaders,
        body: jsonEncode(body),
      );
    });
  }

  Future<dynamic> put(
      String path, {
        Object? body,
        Map<String, String>? headers,
      }) async {
    Map<String, String> requestHeaders = {
      'Content-Type': 'application/json',
    };

    if (headers != null) {
      requestHeaders.addAll(headers);
    }

    return _send(() {
      return _client.put(
        Uri.parse('$baseUrl$path'),
        headers: requestHeaders,
        body: jsonEncode(body),
      );
    });
  }

  Future<dynamic> delete(
      String path, {
        Map<String, String>? headers,
      }) async {
    return _send(() {
      return _client.delete(
        Uri.parse('$baseUrl$path'),
        headers: headers,
      );
    });
  }

  Future<dynamic> _send(
      Future<http.Response> Function() request,
      ) async {
    try {
      final response = await request();

      if (response.statusCode == 401) {
        throw const UnauthorizedException();
      }

      if (response.statusCode == 404) {
        throw const NotFoundException();
      }

      if (response.statusCode >= 500) {
        throw ServerException(response.statusCode);
      }

      if (response.statusCode < 200 ||
          response.statusCode >= 300) {
        throw BadResponseException(
          'HTTP ${response.statusCode}',
        );
      }

      if (response.body.isEmpty) {
        return null;
      }

      try {
        return jsonDecode(response.body);
      } on FormatException catch (e) {
        log(
          'Invalid JSON response: $e',
          name: 'ApiClient',
        );

        throw const BadResponseException(
          'Invalid JSON response',
        );
      }
    } on SocketException catch (e) {
      log(
        'No connection: $e',
        name: 'ApiClient',
      );

      throw const NoConnectionException();
    } on http.ClientException catch (e) {
      log(
        'Request failed: $e',
        name: 'ApiClient',
      );

      throw const NoConnectionException();
    }
  }

  void close() {
    _client.close();
  }
}
