import 'package:cafe/admen/fitchReport.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class AdminDashboard extends StatelessWidget {
  final String adminName;

  AdminDashboard({required this.adminName});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        // false = مايرجعش و يلغي الباك
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text("Welcome, $adminName 👋"),
          backgroundColor: Colors.teal,
          automaticallyImplyLeading: false,
        ),
        body: Padding(
          padding: const EdgeInsets.all(20.0),
          child: GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 15,
            mainAxisSpacing: 15,
            children: [
              _buildDashboardCard(
                context,
                icon: Icons.restaurant_menu,
                title: "Manage Menu",
                color: Colors.green,
              ),
              _buildDashboardCard(
                context,
                icon: Icons.people,
                title: "Manage Staff",
                color: Colors.orange,
              ),

              _buildDashboardCard(
                context,
                icon: Icons.bar_chart,
                title: "Reports",
                color: Colors.purple,
              ),
              _buildDashboardCard(
                context,
                icon: Icons.logout,
                title: "SignOut",
                color: Colors.blue,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDashboardCard(
    BuildContext context, {
    required IconData icon,
    required String title,
    required Color color,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(15),
      onTap: () {
        if (title == "Manage Menu") {
          Navigator.of(context).pushNamed("ManageMenuPage");
        } else if (title == "Manage Staff") {
          Navigator.of(context).pushNamed("ManageStaffPage");
        } else if (title == "Reports") {
          context.read<Fitchreport>().fetchReport();
          Navigator.of(context).pushNamed("ReportsPage");
        } else if (title == "SignOut") {
          Navigator.of(context).pushReplacementNamed("LoginPage");
        }
      },
      child: Card(
        elevation: 6,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        color: color.withOpacity(0.1),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              backgroundColor: color.withOpacity(0.2),
              radius: 30,
              child: Icon(icon, color: color, size: 35),
            ),
            SizedBox(height: 15),
            Text(
              title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.teal[800],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
