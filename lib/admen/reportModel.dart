import 'package:flutter/material.dart';

class Reportmodel extends ChangeNotifier {
  final String Date;

  final int OrderCount;

  final int TotalSales;

  Reportmodel({
    required this.Date,
    required this.OrderCount,
    required this.TotalSales,
  });
  // Factory لتحويل من JSON → Object
  factory Reportmodel.fromJson(Map<String, dynamic> data) {
    return Reportmodel(
      Date: data["order_day"].toString(),
      OrderCount: int.parse(data["total_orders"].toString()),
      TotalSales: int.parse(data["total_cost"].toString()),
    );
  }
}
