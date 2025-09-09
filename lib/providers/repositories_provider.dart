import 'package:flutter/material.dart';

import '../core/network/network_helper.dart';
import '../models/local_model/repositories_model.dart';
import '../services/api_service.dart';
import 'local_provider/repositories_provider.dart';

class RepositoriesProvider extends ChangeNotifier {
  List<RepositoryModel> repositories = [];
  bool isLoading = false;
  bool isPageLoading = false;
  String? errorMessage;

  int currentPage = 1;
  int perPage = 20;
  int totalPages = 1;
  String type = 'flutter';
  String sort = 'stars';
  String order = 'desc';

  Future<void> fetchData() async {
    final online = await isConnected();
    print('online: $online');

    final ApiService _apiService = ApiService(
      apiUrl: '/search/repositories?q=$type&sort=$sort&order=$order',
    );

    isLoading = true;
    repositories.clear();
    notifyListeners();

    if (online) {
      try {
        final jsonData = await _apiService.fetchPaginationData(
          page: currentPage,
          perPage: perPage,
        );
        final List<dynamic> userData = jsonData['items'];
        totalPages = (jsonData['total_count'] / perPage).ceil();

        repositories = userData
            .map((json) => RepositoryModel.fromJson(json))
            .toList();
        await cacheRepositories(repositories);
      } catch (e) {
        errorMessage = e.toString();
        final cached = loadCachedRepositories();
        repositories = cached;
        isLoading = false;
        notifyListeners();
      } finally {
        isLoading = false;
        notifyListeners();
      }
    } else {
      final cached = loadCachedRepositories();
      repositories = cached;
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchNextPage() async {
    final online = await isConnected();

    final ApiService _apiService = ApiService(
      apiUrl: '/search/repositories?q=$type&sort=$sort&order=$order',
    );

    if (currentPage >= totalPages || isPageLoading) return;

    isPageLoading = true;
    notifyListeners();

    if (online) {
    try {
      currentPage++;
      final jsonData = await _apiService.fetchPaginationData(
        page: currentPage,
        perPage: perPage,
      );
      final List<dynamic> userData = jsonData['items'];

      final newUsers = userData
          .map((json) => RepositoryModel.fromJson(json))
          .toList();
      repositories.addAll(newUsers);
      await cacheRepositories(repositories);
    } catch (e) {
      errorMessage = e.toString();
      currentPage--;
      final cached = loadCachedRepositories();
      repositories = cached;
      isPageLoading = false;
      notifyListeners();
    } finally {
      isPageLoading = false;
      notifyListeners();
    }
    } else {
      final cached = loadCachedRepositories();
      repositories = cached;
      isPageLoading = false;
      notifyListeners();
    }
  }
}




