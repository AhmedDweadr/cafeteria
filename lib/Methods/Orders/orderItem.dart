

import 'package:flutter/material.dart';

class OrderItem extends ChangeNotifier {
  final int? id;

   int ?quantity=0;

  //foreign key from Order
   int? Orderid;
   
    //foreign key from MenuItem
   int? MenuItemid;
 

  OrderItem({this.id,  this.quantity, this.Orderid, this.MenuItemid});
  // Factory لتحويل من JSON → Object
  factory OrderItem.fromJson(Map<String, dynamic> data) {
    return OrderItem(
      id: int.parse(data["OrderItemId"].toString()),
      quantity: int.parse(data["quantity"].toString()),
      Orderid: int.parse(data["Orderid"].toString()),
      MenuItemid: int.parse(data["Menuid"].toString()),
    );
  }
  // لتحويل من Object → JSON (لو محتاج تبعته للسيرفر)
  Map<String, String?> toJson() {
    final map = {
      "Orderid": Orderid.toString(),
      "Menuid": MenuItemid.toString(),
      "quantity": quantity.toString(),
    };
    if (id != null) {
      map["OrderItemId"] = id.toString();
    }
    return map;
  }
}
