/// Provider for the charity model
library;

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:charities_profile/model/charity_model.dart';
import 'package:charities_profile/model/details_model.dart';
import 'package:http/http.dart' as http;

class CharityProvider extends ChangeNotifier {
  SingleCharity? charities;

  CharityProvider() {
    fetchCharities();
  }

  Future<void> fetchCharities() async {
    final response = await http.get(
      Uri.parse('https://api.aonk.app/charities_mobile/1'),
    );
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      charities = SingleCharity.fromJson(data);
    }
    notifyListeners();
  }
}

class CharityDetailsProvider extends ChangeNotifier {
  CharityDetails? details;

  CharityDetailsProvider() {
    fetchCharityDetails();
  }

  Future<void> fetchCharityDetails() async {
    final response = await http.get(
      Uri.parse('https://api.aonk.app/charities/1'),
    );
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      details = CharityDetails.fromJson(data);
    }
    notifyListeners();
  }
}
