import 'package:cafe/Card.dart';
import 'package:cafe/Login.dart';
import 'package:cafe/MenuView.dart';
import 'package:cafe/Methods/Menu.dart';
import 'package:cafe/Methods/Orders/ReportDB.dart';
import 'package:cafe/Methods/Orders/addpointtoDB.dart';
import 'package:cafe/Methods/Orders/orderItem.dart';
import 'package:cafe/Methods/Orders/orderItemDB.dart';
import 'package:cafe/Methods/Orders/orderWithdatabase.dart';
import 'package:cafe/Methods/Staff.dart';
import 'package:cafe/Order.dart';
import 'package:cafe/Point.dart';
import 'package:cafe/Register.dart';
import 'package:cafe/admen/fitchReport.dart';
import 'package:cafe/firebase_options.dart';
import 'package:cafe/staff/ManageOrder.dart';
import 'package:cafe/admen/ManageStaff.dart';
import 'package:cafe/admen/Report.dart';
import 'package:cafe/admen/adminDashboard.dart';
import 'package:cafe/admen/manageMenu.dart';
import 'package:cafe/user.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:firebase_core/firebase_core.dart';


import 'firebase_options.dart';


void main() async {
 WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => Menu()),
        ChangeNotifierProvider(create: (_) => Staff()),
        ChangeNotifierProvider(create: (_) => MenuCard()),
        ChangeNotifierProvider(create: (_) => OrderItem()),
        ChangeNotifierProvider(create: (_) => AuthService()),
        ChangeNotifierProvider(create: (_) => loginuser()),
        ChangeNotifierProvider(create: (_) => Orderwithdatabase()),
        ChangeNotifierProvider(create: (_) => Addpointtodb()),
        ChangeNotifierProvider(create: (_) => OrderItemdatabase()),
        ChangeNotifierProvider(create: (_) => ReportOrderdatabase()),
        ChangeNotifierProvider(create: (_) => Fitchreport()),
      ],
      child: CafeteriaApp(),
    ),
  );
}

class CafeteriaApp extends StatelessWidget {
  const CafeteriaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        "RegisterPage": (context) => RegisterPage(),
        "LoginPage": (context) => LoginPage(),

        "MenuPage": (context) => MenuPage(),
        "MyCartPage": (context) => MyCartPage(),
        "MyOrdersPage": (context) => MyOrdersPage(),
        "MyPointsPage": (context) => MyPointsPage(),

        "AdminDashboard": (context) => AdminDashboard(adminName: 'Admin'),
        "ManageMenuPage": (context) => ManageMenuPage(),
        "ManageStaffPage": (context) => ManageStaffPage(),
        "OrdersPage": (context) => OrdersPage(),
        "ReportsPage": (context) => ReportsPage(),
      },

      debugShowCheckedModeBanner: false,
      title: 'Cafeteria System',
      theme: ThemeData(primarySwatch: Colors.teal),

      home: WelcomePage(),
    );
  }
}

class WelcomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal[50],
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.restaurant_menu, size: 100, color: Colors.teal),
            SizedBox(height: 20),
            Text(
              "Arab Cafeteria",
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.teal[800],
              ),
            ),
            SizedBox(height: 10),
            Text(
              "Order your favorite meals & collect loyalty points!",

              style: TextStyle(fontSize: 16, color: Colors.grey[700]),
            ),
            SizedBox(height: 40),

            // Login Button
            ElevatedButton(
              onPressed: () {
                // هنا هنروح لصفحة تسجيل الدخول
                Navigator.of(context).pushNamed("LoginPage");
              },
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 80, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                backgroundColor: Colors.teal,
              ),
              child: Text("Login", style: TextStyle(fontSize: 18)),
            ),

            SizedBox(height: 20),

            // Register Button
            OutlinedButton(
              onPressed: () {
                Navigator.of(context).pushNamed("RegisterPage");
              },
              style: OutlinedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 75, vertical: 15),
                side: BorderSide(color: Colors.teal, width: 2),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              child: Text(
                "Register",
                style: TextStyle(fontSize: 18, color: Colors.teal[800]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
