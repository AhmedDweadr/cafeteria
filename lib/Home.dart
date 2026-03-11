import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  final String studentName;

  HomePage(String s, {required this.studentName});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        // false = مايرجعش و يلغي الباك
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text("Cafeteria Home"),
          backgroundColor: Colors.teal,
          automaticallyImplyLeading: false,
        ),
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Welcome, $studentName 👋",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 20),

                // Menu Button
                ListTile(
                  leading: Icon(
                    Icons.restaurant_menu,
                    color: Colors.teal,
                    size: 30,
                  ),
                  title: Text("View Menu"),
                  subtitle: Text("Browse and add items to your cart"),
                  onTap: () {
                    // Navigate to Menu Page
                    Navigator.of(context).pushNamed("MenuPage");
                  },
                ),
                Divider(),

                // Cart Button
                ListTile(
                  leading: Icon(
                    Icons.shopping_cart,
                    color: Colors.teal,
                    size: 30,
                  ),
                  title: Text("My Cart"),
                  subtitle: Text(
                    "Check your selected items and place an order",
                  ),
                  onTap: () {
                    // Navigate to Cart Page
                    Navigator.of(context).pushNamed("MyCartPage");
                  },
                ),
                Divider(),

                // Orders Button
                ListTile(
                  leading: Icon(
                    Icons.receipt_long,
                    color: Colors.teal,
                    size: 30,
                  ),
                  title: Text("My Orders"),
                  subtitle: Text("Track your order status"),
                  onTap: () {
                    // Navigate to Orders Page
                    Navigator.of(context).pushNamed("MyOrdersPage");
                  },
                ),
                Divider(),

                // Loyalty Points Button
                ListTile(
                  leading: Icon(Icons.star, color: Colors.amber, size: 30),
                  title: Text("My Points"),
                  subtitle: Text("Check and redeem your loyalty points"),
                  onTap: () {
                    // Navigate to Points Page
                    Navigator.of(context).pushNamed("MyPointsPage");
                  },
                ),
                Divider(),

                // Logout Button
                ListTile(
                  leading: Icon(Icons.logout, color: Colors.red, size: 30),
                  title: Text("Logout"),
                  subtitle: Text("Sign out of your account"),
                  onTap: () {
                    // Navigate back to Login Page
                    Navigator.of(context).pushReplacementNamed("LoginPage");
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
