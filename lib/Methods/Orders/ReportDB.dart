import 'dart:convert';

import 'package:cafe/Methods/Orders/order.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ReportOrderdatabase extends ChangeNotifier {
  List<Order> orders = [];

  Future<void> fetchorder(int Student_id) async {
    final url = Uri.parse("http://10.0.2.2/CafeAPI/MakeOrder/SelectOrder.php");
    final response = await http.post(
      url,
      body: {"student_id": Student_id.toString()},
    );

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
}

// Future<void> fetchallorder() async {
//     final url = Uri.parse("http://10.0.2.2/CafeAPI/MakeOrder/SelectOrder.php");
//     final response = await http.post(
//       url,
//       body: {},
//     );

//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);

//       if (data["status"] == "success") {
//         // تحويل الـ List من JSON → Item
//         orders =
//             (data["data"] as List)
//                 .map((item) => Order.OrderfromJson(item))
//                 .toList();

//         print(orders);
//       }
//     }
//     notifyListeners();
//   }
// }
