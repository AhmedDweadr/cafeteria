import 'dart:async';
import 'dart:convert';

import 'package:cafe/Methods/Orders/order.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Orderwithdatabase extends ChangeNotifier {
  List<Order> orders = [];
  Timer? _timer;

  Future<void> fetchorder() async {
    final url = Uri.parse("http://10.0.2.2/CafeAPI/MakeOrder/fitchorder.php");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data["status"] == "success") {
        // تحويل الـ List من JSON → Item
        orders =
            (data["data"] as List).map((item) => Order.fromJson(item)).toList();

        print(orders);
      }
    }
    notifyListeners();
  }

  Future<void> fetchallorder() async {
    final url = Uri.parse(
      "http://10.0.2.2/CafeAPI/MakeOrder/SelectAllOrder.php",
    );
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data["status"] == "success") {
        // تحويل الـ List من JSON → Item
        orders =
            (data["data"] as List)
                .map((item) => Order.OrderfromJson(item))
                .toList();

        print(orders);
      }
    }
    notifyListeners();
  }

  Future<void> addOrderToDB(Order item) async {
    final url = Uri.parse("http://10.0.2.2/CafeAPI/MakeOrder/order.php");

    final response = await http.post(
      url,
      body: item.toJson(), // 👈 هنا بنبعت الـ Object كـ JSON
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data["status"] == "success") {
        await fetchorder();
      }
    }

    notifyListeners();
  }

  Future<void> updatestatus(int id, String status) async {
    final url = Uri.parse("http://10.0.2.2/CafeAPI/MakeOrder/updateStatus.php");
    final response = await http.post(
      url,
      body: {"id": id.toString(), "value": status},
    );

    print("Response: ${response.body}");

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      if (data["status"] == "success") {
        fetchallorder();
      }
    }
    notifyListeners();
  }

  void startAutoFetch() {
    // يعمل refresh كل 5 ثواني
    _timer = Timer.periodic(Duration(seconds: 30), (timer) {
      fetchallorder();
    });
  }

  void stopAutoFetch() {
    _timer?.cancel();
  }
}
