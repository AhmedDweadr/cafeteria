import 'dart:convert';

import 'package:cafe/admen/reportModel.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Fitchreport extends ChangeNotifier {
  List<Reportmodel> reportModel = [];

  Future<void> fetchReport() async {
    final url = Uri.parse("http://10.0.2.2/CafeAPI/MakeOrder/Report.php");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data["status"] == "success") {
        // تحويل الـ List من JSON → Item
        reportModel =
            (data["data"] as List)
                .map((item) => Reportmodel.fromJson(item))
                .toList();
      }
      print("================================");
    }
    notifyListeners();
  }
}
