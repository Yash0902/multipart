import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiHandler {
  final String baseUrl;
  ApiHandler(this.baseUrl);

  // common application/json headers handler
  final Map<String, String> defaultHeaders = {
    'Content-Type': 'application/json',
  };

  // get method for single and multiple
  Future<dynamic> getAll(String endpoint, {int? id}) async {
    final url = id == null ? '$baseUrl/$endpoint' : '$baseUrl/$endpoint/$id';
    try {
      final response = await http.get(Uri.parse(url), headers: defaultHeaders);
      return _handleResponse(response);
    } catch (error) {
      throw Exception("GET error: $error");
    }
  }

  // POST Method
  Future<dynamic> post(String endpoint, Map<String, dynamic> data) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/$endpoint'),
        headers: defaultHeaders,
        body: jsonEncode(data),
      );
      return _handleResponse(response);
    } catch (error) {
      throw Exception("POST error: $error");
    }
  }

  // PUT method
  Future<dynamic> put(
    String endpoint,
    int id,
    Map<String, dynamic> data,
  ) async {
    try {
      final response = await http.put(
        Uri.parse('$baseUrl/$endpoint/$id'),
        headers: defaultHeaders,
        body: jsonEncode(data),
      );
      return _handleResponse(response);
    } catch (error) {
      throw Exception("PUT error: $error");
    }
  }

  //  PATCH method
  Future<dynamic> patch(
    String endpoint,
    int id,
    Map<String, dynamic> data,
  ) async {
    try {
      final response = await http.patch(
        Uri.parse('$baseUrl/$endpoint/$id'),
        headers: defaultHeaders,
        body: jsonEncode(data),
      );
      return _handleResponse(response);
    } catch (error) {
      throw Exception("PATCH error: $error");
    }
  }

  //  DELETE method
  Future<void> delete(String endpoint, int id) async {
    try {
      final response = await http.delete(
        Uri.parse('$baseUrl/$endpoint/$id'),
        headers: defaultHeaders,
      );
      _handleResponse(response);
    } catch (error) {
      throw Exception("DELETE error: $error");
    }
  }

  // Status Code
  dynamic _handleResponse(http.Response response) {
    final statusCode = response.statusCode;
    final body = response.body.isNotEmpty ? jsonDecode(response.body) : {};

    if (statusCode >= 200 && statusCode < 300) {
      return body;
    } else {
      throw Exception("Error ${response.statusCode}: ${body.toString()}");
    }
  }
}
