import 'package:cafe/Login.dart';
import 'package:cafe/Methods/Orders/ReportDB.dart';
import 'package:cafe/Methods/Orders/order.dart';
import 'package:cafe/ordercard.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MyOrdersPage extends StatefulWidget {
  @override
  _MyOrdersPageState createState() => _MyOrdersPageState();
}

class _MyOrdersPageState extends State<MyOrdersPage> with TickerProviderStateMixin {
  late TabController _tabController;
  @override
  void initState() {
    super.initState();
     _tabController = TabController(length: 2, vsync: this);

    final userLoginProvider = context.read<loginuser>();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ReportOrderdatabase>().fetchorder(userLoginProvider.id);
    });
  }

  Color getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case "pending":
        return Colors.orange;
      case "completed":
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  Widget buildOrderList(List<Order> orders) {
    return ListView.builder(
      itemCount: orders.length,
      itemBuilder: (context, index) {
        final order = orders[index];
        return Card(
          margin: EdgeInsets.all(10),
          child: ListTile(
            title: Text("Order #${order.id}  "),
            subtitle: Text(
              "Date: ${order.order_date}\nStatus: ${order.Status}",
            ),
            trailing: Text(
              "${order.total_cost} EGP",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: getStatusColor(order.Status),
              ),
            ),
            onTap:
                () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder:
                        (context) =>
                            OrderDetailsPage(menuItems: order.menuItems),
                  ),
                ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final ReportOrderProvider = context.watch<ReportOrderdatabase>();
    final pendingOrders =
        ReportOrderProvider.orders
            .where((order) => order.Status.toLowerCase() == "pending")
            .toList();
    final completedOrders =
        ReportOrderProvider.orders
            .where((order) => order.Status.toLowerCase() == "completed")
            .toList();

    return Scaffold(
      appBar: AppBar(
        title: Text("Manage Orders"),
        backgroundColor: const Color.fromARGB(255, 33, 243, 233),
        bottom: TabBar(
          controller: _tabController,
          tabs: [
            Tab(
              text: "Pending",

              icon: Icon(Icons.pending_actions, size: 35, color: Colors.orange),
            ),
            Tab(
              text: "Completed",
              icon: Icon(
                Icons.check,
                size: 35,
                color: const Color.fromARGB(255, 5, 63, 7),
              ),
            ),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          buildOrderList(pendingOrders),
          buildOrderList(completedOrders),
        ],
      ),
    );
  }
}

