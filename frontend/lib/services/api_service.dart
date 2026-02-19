import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import '../models/transaction.dart';

class ApiService {
  // Android emulator uses 10.0.2.2 to reach the host machine's localhost.
  // Change this to 'localhost' if running on iOS simulator or web.
  // static const String baseUrl = 'http://10.0.2.2:3000';

  static const String baseUrl = 'http://localhost:3000';

  Future<List<Transaction>> getTransactions() async {
    final response = await _get('/transactions');
    final List<dynamic> data = json.decode(response.body);
    return data.map((item) => Transaction.fromJson(item)).toList();
  }

  Future<Transaction> getTransaction(String id) async {
    final response = await _get('/transactions/$id');
    return Transaction.fromJson(json.decode(response.body));
  }

  Future<Transaction> createTransaction(Map<String, dynamic> data) async {
    final response = await _post('/transactions', data);
    return Transaction.fromJson(json.decode(response.body));
  }

  Future<Transaction> updateTransaction(
    String id,
    Map<String, dynamic> data,
  ) async {
    final response = await _patch('/transactions/$id', data);
    return Transaction.fromJson(json.decode(response.body));
  }

  Future<void> deleteTransaction(String id) async {
    await _delete('/transactions/$id');
  }

  Future<TransactionSummary> getSummary() async {
    final response = await _get('/summary');
    return TransactionSummary.fromJson(json.decode(response.body));
  }

  // -- helpers --

  Future<http.Response> _get(String path) async {
    try {
      final response = await http.get(Uri.parse('$baseUrl$path'));
      _ensureSuccess(response);
      return response;
    } on SocketException {
      throw Exception(
        'Could not connect to the server. Is the backend running?',
      );
    }
  }

  Future<http.Response> _post(String path, Map<String, dynamic> body) async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl$path'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(body),
      );
      _ensureSuccess(response);
      return response;
    } on SocketException {
      throw Exception(
        'Could not connect to the server. Is the backend running?',
      );
    }
  }

  Future<http.Response> _patch(String path, Map<String, dynamic> body) async {
    try {
      final response = await http.patch(
        Uri.parse('$baseUrl$path'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(body),
      );
      _ensureSuccess(response);
      return response;
    } on SocketException {
      throw Exception(
        'Could not connect to the server. Is the backend running?',
      );
    }
  }

  Future<http.Response> _delete(String path) async {
    try {
      final response = await http.delete(Uri.parse('$baseUrl$path'));
      _ensureSuccess(response);
      return response;
    } on SocketException {
      throw Exception(
        'Could not connect to the server. Is the backend running?',
      );
    }
  }

  void _ensureSuccess(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) return;

    try {
      final body = json.decode(response.body);
      final message = body['message'];
      if (message is List) {
        throw Exception(message.join(', '));
      }
      throw Exception(message ?? 'Something went wrong');
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Request failed (${response.statusCode})');
    }
  }
}
