import 'package:cafe/Methods/MenuItem.dart';
import 'package:flutter/material.dart';


// }

class OrderDetailsPage extends StatelessWidget {
  final List<MenuItem> menuItems;

  OrderDetailsPage({required this.menuItems});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("My Cart"), backgroundColor: Colors.teal),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: menuItems.length,
              itemBuilder: (context, index) {
                final item = menuItems[index];

                return Card(
                  margin: EdgeInsets.all(10),
                  child: ListTile(
                    title: Text(
                      item.name,
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      "Price: ${item.price} EGP\nQty: ${item.quantity}",
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
