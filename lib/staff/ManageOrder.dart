import 'package:cafe/Methods/Orders/order.dart';
import 'package:cafe/Methods/Orders/orderWithdatabase.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class OrdersPage extends StatefulWidget {
  @override
  _OrdersPageState createState() => _OrdersPageState();
}

class _OrdersPageState extends State<OrdersPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();

    _tabController = TabController(length: 2, vsync: this);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<Orderwithdatabase>().fetchallorder();
      context.read<Orderwithdatabase>().startAutoFetch();
    });
  }

  // @override
  // void dispose() {
  //   context.read<Orderwithdatabase>().stopAutoFetch();
  //   super.dispose();
  // }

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

  void showOrderDetails(Order order) {
    final orderwithdatabase = context.read<Orderwithdatabase>();
    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: Text("Order #${order.id}"),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("Date: ${order.order_date}"),
                Text("Status: ${order.Status}"),
                Divider(),
                ...order.menuItems.map<Widget>(
                  (item) => ListTile(
                    title: Text("${item.name} x${item.quantity}"),
                    trailing: Text("${item.price} EGP"),
                  ),
                ),
                Divider(),
                Text(
                  "Total: ${order.total_cost} EGP",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: Text("Close"),
              ),
              if (order.Status.toLowerCase() == "pending")
                ElevatedButton(
                  onPressed: () {
                    orderwithdatabase.updatestatus(order.id!, "Completed");
                    Navigator.pop(context);
                  },
                  child: Text("Mark as Completed"),
                ),
            ],
          ),
    );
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
            onTap: () => showOrderDetails(order),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final orderwithdatabase = context.watch<Orderwithdatabase>();
    final pendingOrders =
        orderwithdatabase.orders
            .where((order) => order.Status.toLowerCase() == "pending")
            .toList();
    final completedOrders =
        orderwithdatabase.orders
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
