import 'package:flutter/material.dart';

import '../models/sample_model.dart';
import '../services/api_service.dart';

class SampleProvider extends ChangeNotifier {

  SampleModel? sampleData;
  bool isLoading = false;
  String? errorMessage;

  Future<void> fetchData({required String id}) async {

    final ApiService _apiService = ApiService(apiUrl: "/api/users/$id");

    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final jsonData = await _apiService.fetchSampleData();
      sampleData = SampleModel.fromJson(jsonData['data']);
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
