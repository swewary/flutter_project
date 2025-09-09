import 'package:flutter/material.dart';

import '../models/local_model/repo_detail_model.dart';
import '../services/api_service.dart';

class RepoDetailsProvider extends ChangeNotifier {

  RepositoryDetailModel? repoData;
  bool isLoading = false;
  String? errorMessage;

  Future<void> fetchData({required owner, required repo}) async {

    final getOwner = owner;
    final getRepo = repo;


    print("/repos/$getOwner/$getRepo");
    final ApiService _apiService = ApiService(apiUrl: "/repos/$getOwner/$getRepo");

    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final jsonData = await _apiService.fetchSampleData();
      repoData = RepositoryDetailModel.fromJson(jsonData);
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
