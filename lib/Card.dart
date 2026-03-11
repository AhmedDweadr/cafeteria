import 'package:cafe/Login.dart';
import 'package:cafe/MenuView.dart';

import 'package:cafe/Methods/Orders/Point.dart';
import 'package:cafe/Methods/Orders/addpointtoDB.dart';

import 'package:cafe/Methods/Orders/order.dart';
import 'package:cafe/Methods/Orders/orderItem.dart';
import 'package:cafe/Methods/Orders/orderItemDB.dart';
import 'package:cafe/Methods/Orders/orderWithdatabase.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MyCartPage extends StatefulWidget {
  @override
  _MyCartPageState createState() => _MyCartPageState();
}

class _MyCartPageState extends State<MyCartPage> {
  double totalPrice() {
    final cardProvider = context.read<MenuCard>();
    double total = 0;

    for (var item in cardProvider.orderItem) {
      int qty = cardProvider.itemQuantities[item.id] ?? 1;
      total += item.price * qty;
    }
    return total;
  }

  void increaseQuantity(int itemId) {
    final cardProvider = context.read<MenuCard>();
    setState(() {
      cardProvider.itemQuantities[itemId] =
          (cardProvider.itemQuantities[itemId] ?? 1) + 1;
    });
  }

  void decreaseQuantity(int itemId) {
    final cardProvider = context.read<MenuCard>();
    setState(() {
      if ((cardProvider.itemQuantities[itemId] ?? 1) > 1) {
        cardProvider.itemQuantities[itemId] =
            (cardProvider.itemQuantities[itemId] ?? 1) - 1;
      }
    });
  }

  void removeItem(int index) {
    final cardProvider = context.read<MenuCard>();
    final removedItem = cardProvider.orderItem[index];
    cardProvider.itemQuantities.remove(removedItem.id);
    cardProvider.orderItem.removeAt(index);
    setState(() {});
  }

  double ponit_awarded() {
    return (totalPrice() / 50) * 10;
  }

  void placeOrder() async {
    final UserLoginProvider = context.read<loginuser>();
    final OrderDB = context.read<Orderwithdatabase>();
    final pointDB = context.read<Addpointtodb>();
    final cardProvider = context.read<MenuCard>();
    final orderItemProvider = context.read<OrderItemdatabase>();

    if (cardProvider.orderItem.isNotEmpty) {
      Order order = Order(
        Student_id: UserLoginProvider.id,
        total_cost: totalPrice(),
        point_awarded: ponit_awarded(),
        Status: "pending",
      );

      await OrderDB.addOrderToDB(order);

      Points point = Points(
        Student_id: UserLoginProvider.id,
        Point: ponit_awarded(),
      );
      await pointDB.addPointToDB(point);

      await OrderDB.fetchorder();
      int? orderid = OrderDB.orders.last.id;

      for (var item in cardProvider.orderItem) {
        OrderItem orderItem = OrderItem(
          Orderid: orderid,
          MenuItemid: item.id,
          quantity: cardProvider.itemQuantities[item.id],
        );
        await orderItemProvider.addOrderitemToDB(orderItem);
      }

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Order placed successfully!")));

      setState(() {
        cardProvider.orderItem.clear();
        cardProvider.itemQuantities.clear();
      });
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("No Item")));
    }
  }

  @override
  Widget build(BuildContext context) {
    final cardProvider = context.watch<MenuCard>();

    return Scaffold(
      appBar: AppBar(title: Text("My Cart"), backgroundColor: Colors.teal),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cardProvider.orderItem.length,
              itemBuilder: (context, index) {
                final item = cardProvider.orderItem[index];
                final qty = cardProvider.itemQuantities[item.id] ?? 1;

                return Card(
                  margin: EdgeInsets.all(10),
                  child: ListTile(
                    title: Text(
                      item.name,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text("Price: ${item.price} EGP\nQty: $qty"),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(Icons.remove_circle, color: Colors.red),
                          onPressed: () => decreaseQuantity(item.id!),
                        ),
                        IconButton(
                          icon: Icon(Icons.add_circle, color: Colors.green),
                          onPressed: () => increaseQuantity(item.id!),
                        ),
                        IconButton(
                          icon: Icon(Icons.delete, color: Colors.grey),
                          onPressed: () => removeItem(index),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // الإجمالي + زرار إتمام الطلب
          Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.teal[50],
              border: Border(top: BorderSide(color: Colors.teal)),
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Total:",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "${totalPrice()} EGP",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.teal,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 15),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    padding: EdgeInsets.symmetric(vertical: 15, horizontal: 80),
                  ),
                  onPressed: placeOrder,
                  child: Text("Place Order", style: TextStyle(fontSize: 18)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
