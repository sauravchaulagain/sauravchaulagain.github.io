import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:portfolio/common/constant/constants.dart';

class PortfolioDataProvider {
  Future<Map<String, dynamic>> fetchPortfolio() async {
    // Not cached, so "Try again" makes a new request after a failure.
    final response = await rootBundle.loadString(
      Constants.portfolioData,
      cache: false,
    );

    return jsonDecode(response) as Map<String, dynamic>;
  }
}
