import 'package:flutter/foundation.dart';
import '../models/transaction.dart';
import '../services/api_service.dart';

enum TransactionFilter { all, income, expense }

class TransactionProvider extends ChangeNotifier {
  final ApiService _api = ApiService();

  List<Transaction> _transactions = [];
  TransactionSummary? _summary;
  bool _isLoading = false;
  String? _error;
  TransactionFilter _filter = TransactionFilter.all;

  List<Transaction> get transactions {
    if (_filter == TransactionFilter.income) {
      return _transactions.where((t) => t.isIncome).toList();
    }
    if (_filter == TransactionFilter.expense) {
      return _transactions.where((t) => !t.isIncome).toList();
    }
    return _transactions;
  }

  TransactionSummary? get summary => _summary;
  bool get isLoading => _isLoading;
  String? get error => _error;
  TransactionFilter get filter => _filter;

  void setFilter(TransactionFilter value) {
    _filter = value;
    notifyListeners();
  }

  Future<void> loadData() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final results = await Future.wait([
        _api.getTransactions(),
        _api.getSummary(),
      ]);
      _transactions = results[0] as List<Transaction>;
      _summary = results[1] as TransactionSummary;
    } catch (e) {
      _error = _cleanError(e);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> createTransaction(Map<String, dynamic> data) async {
    await _api.createTransaction(data);
    await loadData();
  }

  Future<void> updateTransaction(String id, Map<String, dynamic> data) async {
    await _api.updateTransaction(id, data);
    await loadData();
  }

  Future<void> deleteTransaction(String id) async {
    await _api.deleteTransaction(id);
    await loadData();
  }

  String _cleanError(Object error) {
    final msg = error.toString();
    // Strip the leading "Exception: " that Dart adds
    if (msg.startsWith('Exception: ')) {
      return msg.substring(11);
    }
    return msg;
  }
}
