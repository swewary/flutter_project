import 'package:flutter/material.dart';

import '../models/local_model/repositories_model.dart';
import '../models/sample_model.dart';
import '../services/api_service.dart';

class PaginationProvider extends ChangeNotifier {
  List<RepositoryModel> users = [];
  bool isLoading = false;
  bool isPageLoading = false;
  String? errorMessage;

  int currentPage = 1;
  int perPage = 10;
  int totalPages = 1;
  String type = 'flutter';
  String sort = 'stars';

  Future<void> fetchData() async {

    final ApiService _apiService = ApiService(apiUrl: '/search/repositories?q=$type&sort=$sort');

    isLoading = true;
    currentPage = 1;
    perPage = 10;
    users.clear();
    notifyListeners();

    try {
      final jsonData = await _apiService.fetchPaginationData(page: currentPage, perPage: perPage);
      final List<dynamic> userData = jsonData['items'];
      totalPages = (jsonData['total_count'] / perPage).ceil();

      users = userData.map((json) => RepositoryModel.fromJson(json)).toList();
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchNextPage() async {
    final ApiService _apiService = ApiService(apiUrl: '/search/repositories?q=$type&sort=$sort');

    if (currentPage >= totalPages || isPageLoading) return;

    isPageLoading = true;
    notifyListeners();

    try {
      currentPage++;
      final jsonData = await _apiService.fetchPaginationData(page: currentPage, perPage: perPage);
      final List<dynamic> userData = jsonData['items'];

      final newUsers = userData.map((json) => RepositoryModel.fromJson(json)).toList();
      users.addAll(newUsers);
    } catch (e) {
      errorMessage = e.toString();
      currentPage--; // rollback if error
    } finally {
      isPageLoading = false;
      notifyListeners();
    }
  }
}
