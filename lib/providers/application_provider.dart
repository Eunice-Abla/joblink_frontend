import 'dart:convert';
import 'package:flutter/material.dart';
import '../models/application_model.dart';
import '../models/offer_model.dart';
import '../services/api_service.dart';
import '../data/mock_data.dart';

class ApplicationProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  List<ApplicationModel> _applications = [];
  bool _isLoading = false;

  List<ApplicationModel> get applications => _applications;
  bool get isLoading => _isLoading;

  Future<void> fetchUserApplications(String userId) async {
    _isLoading = true;
    notifyListeners();
    try {
      final response = await _apiService.get("/applications/my");
      if (response.statusCode == 200) {
        List<dynamic> data = jsonDecode(response.body);
        _applications = data.map((json) => ApplicationModel.fromJson(json)).toList();
      } else {
        print("ApplicationProvider: Server error ${response.statusCode}. Using mock data.");
        _applications = MockData.mockApplications;
      }
    } catch (e) {
      print("ApplicationProvider Error: $e. Using mock data.");
      _applications = MockData.mockApplications;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<String?> submitApplication({
    required String userId,
    required OfferModel offer,
  }) async {
    _isLoading = true;
    notifyListeners();
    try {
      final response = await _apiService.post("/applications", {
        "offerId": offer.id,
      });

      if (response.statusCode == 201 || response.statusCode == 200) {
        final newApp = ApplicationModel.fromJson(jsonDecode(response.body));
        _applications.insert(0, newApp);
        _isLoading = false;
        notifyListeners();
        return null;
      } else {
        _isLoading = false;
        notifyListeners();
        return "Erreur lors de l'envoi de la candidature.";
      }
    } catch (e) {
      print("ApplicationProvider Error: $e");
      _isLoading = false;
      notifyListeners();
      return "Erreur de connexion serveur.";
    }
  }
}
