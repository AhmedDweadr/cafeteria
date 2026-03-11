import 'package:cafe/admen/fitchReport.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ReportsPage extends StatefulWidget {
  const ReportsPage({super.key});

  @override
  State<ReportsPage> createState() => _ReportsPageState();
}

class _ReportsPageState extends State<ReportsPage> {
  @override
  Widget build(BuildContext context) {
    final fitchreport = context.watch<Fitchreport>();

    int totalOrders = 0;
    double totalRevenue = 0;

    for (var r in fitchreport.reportModel) {
      totalOrders += r.OrderCount;
      totalRevenue += r.TotalSales;
    }

    return Scaffold(
      appBar: AppBar(title: Text("Reports"), backgroundColor: Colors.purple),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Summary Cards
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildSummaryCard(
                  "Total Orders",
                  "$totalOrders",
                  const Color.fromARGB(255, 152, 8, 171),
                ),
                _buildSummaryCard(
                  "Total Revenue",
                  "${totalRevenue.toStringAsFixed(2)} EGP",
                  const Color.fromARGB(255, 150, 7, 186),
                ),
              ],
            ),

            SizedBox(height: 20),

            // Daily Reports Table
            Expanded(
              child: ListView.builder(
                itemCount: fitchreport.reportModel.length,
                itemBuilder: (context, index) {
                  final r = fitchreport.reportModel[index];

                  return Card(
                    margin: EdgeInsets.symmetric(vertical: 6),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Colors.purple,
                        child: Text("O"),
                      ),
                      title: Text("${r.Date}"),
                      subtitle: Text("Orders: ${r.OrderCount}"),
                      trailing: Text(
                        "${r.TotalSales} EGP",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                          color: const Color.fromARGB(255, 9, 104, 12),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCard(String title, String value, Color color) {
    return Card(
      elevation: 5,
      color: const Color.fromARGB(17, 91, 109, 118),
      child: Container(
        width: 170,
        height: 150,
        padding: EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
            SizedBox(height: 10),
            Text(
              value,
              style: TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
                color: const Color.fromARGB(255, 8, 71, 40),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
