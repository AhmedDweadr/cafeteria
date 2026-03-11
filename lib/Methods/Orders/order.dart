import 'package:cafe/Methods/MenuItem.dart';

class Order {
  final int? id;
  final int Student_id;
  final double total_cost;
  final double point_awarded;
  final String Status;
  final String? order_date;

  List<MenuItem> menuItems; // 👈 بدل ما كان MenuItem? خليها List<MenuItem>

  Order({
    this.id,
    required this.Student_id,
    required this.total_cost,
    required this.point_awarded,
    required this.Status,
    this.order_date,

    this.menuItems = const [], // قيمة افتراضية فاضية
  });

  // Factory لتحويل من JSON → Object (من غير items)
  factory Order.fromJson(Map<String, dynamic> data) {
    return Order(
      id: int.parse(data["Order_id"].toString()),
      Student_id: int.parse(data["Student_id"].toString()),
      total_cost: double.parse(data["Total_Cost"].toString()),
      point_awarded: double.parse(data["points_awarded"].toString()),
      Status: data["status"],
      order_date: data["order_Date"],
    );
  }

  // Factory لتحويل من JSON → Object (مع items)
  factory Order.OrderfromJson(Map<String, dynamic> data) {
    return Order(
      id: int.tryParse(data["order_id"].toString()) ?? 0,
      Student_id: int.tryParse(data["student_id"].toString()) ?? 0,
      total_cost: double.tryParse(data["total_cost"].toString()) ?? 0.0,
      point_awarded:
          double.tryParse(data["points_awarded"]?.toString() ?? "0") ?? 0.0,
      Status: data["status"]?.toString() ?? "",
      order_date: data["order_date"]?.toString() ?? "",
      menuItems:
          (data["items"] != null && data["items"] is List)
              ? (data["items"] as List)
                  .map((e) => MenuItem.orderfromJson(e))
                  .toList()
              : [],
    );
  }

  // لتحويل من Object → JSON (لو محتاج تبعته للسيرفر)
  Map<String, dynamic> toJson() {
    final map = {
      "StudentId": Student_id.toString(),
      "Total_Cost": total_cost.toString(),
      "point_awarded": point_awarded.toString(),
      "status": Status,
    };
    if (id != null) {
      map["Order_id"] = id.toString();
    }
    return map;
  }
}
