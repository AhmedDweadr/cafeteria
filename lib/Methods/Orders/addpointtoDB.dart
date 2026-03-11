import 'dart:convert';

import 'package:cafe/Methods/Orders/Point.dart';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Addpointtodb extends ChangeNotifier {
  List<Points> point = [];

  Future<void> fetchpoint() async {
    final url = Uri.parse("http://10.0.2.2/CafeAPI/MakeOrder/point.php");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data["status"] == "success") {
        // تحويل الـ List من JSON → Item
        point =
            (data["points"] as List)
                .map((item) => Points.fromJson(item))
                .toList();
      }
    }
    notifyListeners();
  }

  Future<void> addPointToDB(Points item) async {
    final url = Uri.parse("http://10.0.2.2/CafeAPI/MakeOrder/point.php");

    await http.post(
      url,
      body: item.toJson(), // 👈 هنا بنبعت الـ Object كـ JSON
    );

    notifyListeners();
  }
}
