import 'dart:convert';
import 'dart:io';
import 'dart:async';
import 'package:http/http.dart' as http;
import '../constants/api_constants.dart';
import 'user_service.dart';

class ApiException implements Exception {
  final int? statusCode;
  final String message;
  ApiException({this.statusCode, required this.message});

  @override
  String toString() => 'ApiException [$statusCode]: $message';
}

class ApiService {
  ApiService._internal();
  static final ApiService _instance = ApiService._internal();
  factory ApiService() => _instance;

  String get _baseUrl => ApiConstants.baseUrl;

  Future<Map<String, String>> get _authHeaders async {
    final userService = UserService();
    final token = await userService.getToken();
    final headers = <String, String>{'Content-Type': 'application/json'};
    if (token != null && token.isNotEmpty) {
      headers['Authorization'] = 'Bearer $token';
    }
    return headers;
  }

  Uri _uri(String path, [Map<String, dynamic>? queryParams]) {
    final uri = Uri.parse('$_baseUrl$path');
    if (queryParams != null && queryParams.isNotEmpty) {
      return uri.replace(
          queryParameters: queryParams.map((k, v) => MapEntry(k, v.toString())));
    }
    return uri;
  }

  String _connectionErrorMsg(String url) {
    return "Cannot connect to backend at $url.\n\n"
        "Please make sure the Node.js server is running on port 5000.\n"
        "If using a physical device, update ApiConstants.baseUrl "
        "to your machine's local IP (e.g., http://192.168.1.5:5000).";
  }

  Future<dynamic> get(String path, {Map<String, dynamic>? queryParams}) async {
    final url = _uri(path, queryParams).toString();
    try {
      final headers = await _authHeaders;
      final response = await http
          .get(_uri(path, queryParams), headers: headers)
          .timeout(ApiConstants.timeout);
      return _processResponse(response);
    } on TimeoutException catch (_) {
      throw ApiException(message: 'Request to $url timed out. Is the backend running and reachable?');
    } on http.ClientException catch (_) {
      throw ApiException(message: _connectionErrorMsg(url));
    } on SocketException catch (_) {
      throw ApiException(message: _connectionErrorMsg(url));
    } on FormatException catch (_) {
      throw ApiException(message: 'Bad response format from server.');
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  Future<dynamic> post(String path,
      {Map<String, dynamic>? body, Map<String, String>? extraHeaders}) async {
    final url = _uri(path).toString();
    try {
      final headers = await _authHeaders;
      final allHeaders = {...headers, ...?extraHeaders};
      final response = await http
          .post(
            _uri(path),
            headers: allHeaders,
            body: body != null ? json.encode(body) : null,
          )
          .timeout(ApiConstants.timeout);
      return _processResponse(response);
    } on TimeoutException catch (_) {
      throw ApiException(message: 'Request to $url timed out. Is the backend running and reachable?');
    } on http.ClientException catch (_) {
      throw ApiException(message: _connectionErrorMsg(url));
    } on SocketException catch (_) {
      throw ApiException(message: _connectionErrorMsg(url));
    } on FormatException catch (_) {
      throw ApiException(message: 'Bad response format from server.');
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  Future<dynamic> put(String path,
      {Map<String, dynamic>? body, Map<String, String>? extraHeaders}) async {
    final url = _uri(path).toString();
    try {
      final headers = await _authHeaders;
      final allHeaders = {...headers, ...?extraHeaders};
      final response = await http
          .put(
            _uri(path),
            headers: allHeaders,
            body: body != null ? json.encode(body) : null,
          )
          .timeout(ApiConstants.timeout);
      return _processResponse(response);
    } on TimeoutException catch (_) {
      throw ApiException(message: 'Request to $url timed out. Is the backend running and reachable?');
    } on http.ClientException catch (_) {
      throw ApiException(message: _connectionErrorMsg(url));
    } on SocketException catch (_) {
      throw ApiException(message: _connectionErrorMsg(url));
    } on FormatException catch (_) {
      throw ApiException(message: 'Bad response format from server.');
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  Future<dynamic> delete(String path,
      {Map<String, String>? extraHeaders}) async {
    final url = _uri(path).toString();
    try {
      final headers = await _authHeaders;
      final allHeaders = {...headers, ...?extraHeaders};
      final response = await http
          .delete(_uri(path), headers: allHeaders)
          .timeout(ApiConstants.timeout);
      return _processResponse(response);
    } on TimeoutException catch (_) {
      throw ApiException(message: 'Request to $url timed out. Is the backend running and reachable?');
    } on http.ClientException catch (_) {
      throw ApiException(message: _connectionErrorMsg(url));
    } on SocketException catch (_) {
      throw ApiException(message: _connectionErrorMsg(url));
    } on FormatException catch (_) {
      throw ApiException(message: 'Bad response format from server.');
    } catch (e) {
      throw ApiException(message: e.toString());
    }
  }

  dynamic _processResponse(http.Response response) {
    final body = response.body.isNotEmpty ? json.decode(response.body) : null;
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return body;
    }
    final message =
        body is Map ? (body['message'] ?? 'Request failed') : 'Request failed';
    throw ApiException(statusCode: response.statusCode, message: message);
  }
}

