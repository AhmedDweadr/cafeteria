import 'package:flutter/material.dart';

class MyPointsPage extends StatefulWidget {
  @override
  _MyPointsPageState createState() => _MyPointsPageState();
}

class _MyPointsPageState extends State<MyPointsPage> {
  int currentPoints = 120; // قيمة تجريبية (هتيجي من API بعدين)

  void redeemPoints(int points, String reward) {
    if (currentPoints >= points) {
      setState(() {
        currentPoints -= points;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("You redeemed $points points for $reward 🎉")),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Not enough points! 😢")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("My Points"),
        backgroundColor: Colors.teal,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // Current Points
            Card(
              color: Colors.teal[50],
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15)),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  children: [
                    Icon(Icons.star, color: Colors.amber, size: 50),
                    SizedBox(height: 10),
                    Text(
                      "Your Points",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    Text(
                      "$currentPoints",
                      style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.teal),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 30),

            // Redeem Options
            Text("Redeem your points:",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 15),

            Card(
              child: ListTile(
                leading: Icon(Icons.local_cafe, color: Colors.brown),
                title: Text("Free Coffee"),
                subtitle: Text("100 points"),
                trailing: ElevatedButton(
                  style:
                      ElevatedButton.styleFrom(backgroundColor: Colors.teal),
                  onPressed: () => redeemPoints(100, "Free Coffee"),
                  child: Text("Redeem"),
                ),
              ),
            ),
            Card(
              child: ListTile(
                leading: Icon(Icons.discount, color: Colors.blue),
                title: Text("10 EGP Discount"),
                subtitle: Text("50 points"),
                trailing: ElevatedButton(
                  style:
                      ElevatedButton.styleFrom(backgroundColor: Colors.teal),
                  onPressed: () => redeemPoints(50, "10 EGP Discount"),
                  child: Text("Redeem"),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
