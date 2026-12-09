import 'package:http/http.dart' as http;

import 'dart:async';
import 'dart:io';
import 'dart:convert';

import 'api_exception.dart';

import 'dart:developer';

import 'package:users_api2/core/storage/token_store.dart';
import 'package:users_api2/core/env.dart';

class ApiClient {
  ApiClient({
    http.Client? client,
    this.host = Env.host,
    required this.secureStore,
  }) : _client = client ?? http.Client();

  final TokenStore secureStore;
  final http.Client _client;
  String host;

  Future<http.Response> _send(Future<http.Response> Function() call) async {
    try {
      return await call().timeout(const Duration(seconds: 10));
    } on SocketException {
      throw const NoConnectionException();
    } on TimeoutException {
      throw const NoConnectionException();
    }
  }

  void _check(http.Response response) {
    if (response.statusCode == 401) {
      throw const UnauthorizedException();
    }

    if (response.statusCode == 404) {
      throw const NotFoundException();
    }

    if (response.statusCode >= 500) {
      throw ServerException(response.statusCode);
    }
  }

  dynamic _decode(http.Response response) {
    try {
      return jsonDecode(response.body);
    } on FormatException {
      throw const BadResponseException();
    }
  }

  Future<Map<String, String>> getHeaders() async {
    final token = await secureStore.readToken();

    return {
      'Accept': 'application/json',
      if (token case final String value) 'Authorization': 'Bearer $value',
    };
  }

  Future<http.Response> get(Uri uri) async {
    final requestHeaders = await getHeaders();
    final response = await _send(
      () => _client.get(uri, headers: requestHeaders),
    );

    _check(response);
    log('HTTP ${response.statusCode}', name: 'api');

    return response;
  }

  Future<http.Response> post(Uri uri, {required String body}) async {
    final requestHeaders = await getHeaders();
    final response = await _send(
      () => _client.post(
        uri,
        headers: {...requestHeaders, 'Content-Type': 'application/json'},
        body: body,
      ),
    );

    _check(response);
    log('HTTP ${response.statusCode}', name: 'api');

    return response;
  }

  dynamic decode(http.Response response) {
    return _decode(response);
  }
}
