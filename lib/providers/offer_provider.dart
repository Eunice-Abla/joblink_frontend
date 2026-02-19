import 'dart:convert';
import 'package:flutter/material.dart';
import '../models/offer_model.dart';
import '../services/api_service.dart';
import '../data/mock_data.dart';

class OfferProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  List<OfferModel> _offers = [];
  bool _isLoading = false;

  List<OfferModel> get offers => _offers;
  bool get isLoading => _isLoading;

  OfferProvider() {
    fetchOffers();
  }

  Future<void> fetchOffers() async {
    _isLoading = true;
    notifyListeners();
    try {
      final response = await _apiService.get("/offers");
      if (response.statusCode == 200) {
        List<dynamic> data = jsonDecode(response.body);
        _offers = data.map((json) => OfferModel.fromJson(json)).toList();
        if (_offers.isEmpty) {
          // If backend is empty, maybe use mocks for demo
          _offers = MockData.mockOffers;
        }
      } else {
        print("OfferProvider: Server error ${response.statusCode}. Using mock data.");
        _offers = MockData.mockOffers;
      }
    } catch (e) {
      print("OfferProvider Error: $e. Using mock data.");
      _offers = MockData.mockOffers;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  List<OfferModel> searchOffers(String query) {
    if (query.isEmpty) return _offers;
    return _offers
        .where((offer) =>
            offer.title.toLowerCase().contains(query.toLowerCase()) ||
            offer.company.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }
}
