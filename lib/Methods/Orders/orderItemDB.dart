//import 'dart:convert';

import 'package:cafe/Methods/Orders/orderItem.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class OrderItemdatabase extends ChangeNotifier {
  List<OrderItem> orders = [];

  // Future<void> fetchorder() async {
  //   final url = Uri.parse("http://10.0.2.2/CafeAPI/MakeOrder/OrderItem.php");
  //   final response = await http.get(url);

  //   if (response.statusCode == 200) {
  //     final data = jsonDecode(response.body);

  //     if (data["status"] == "success") {
  //       // تحويل الـ List من JSON → Item
  //       orders =
  //           (data["data"] as List)
  //               .map((item) => OrderItem.fromJson(item))
  //               .toList();
  //     }
  //   }
  //   notifyListeners();
  // }

  Future<void> addOrderitemToDB(OrderItem item) async {
    final url = Uri.parse("http://10.0.2.2/CafeAPI/MakeOrder/OrderItem.php");

    await http.post(
      url,
      body: item.toJson(), // 👈 هنا بنبعت الـ Object كـ JSON
    );

    notifyListeners();
  }
}
