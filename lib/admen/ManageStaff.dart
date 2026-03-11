import 'package:cafe/Methods/Staff.dart';
import 'package:cafe/Methods/StaffItem.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ManageStaffPage extends StatefulWidget {
  @override
  _ManageStaffPageState createState() => _ManageStaffPageState();
}

// متنساش تخزن فى ال database
// بعد كل save or delete
// كل داله ليها API

class _ManageStaffPageState extends State<ManageStaffPage> {
  @override
  void initState() {
    super.initState();
    // استدعاء الـ API أول ما الصفحة تفتح
    // باستخدام Future.microtask لضمان أن الـ context جاهز
    // يعنى bulild تم استدعاؤه
    Future.microtask(() => context.read<Staff>().fetchStaff());
  }

  void addStaff() {
    final StaffProvider = context.read<Staff>();

    TextEditingController nameCtrl = TextEditingController();
    TextEditingController emailCtrl = TextEditingController();
    String role = "Chef";

    showDialog(
      context: context,
      builder:
          (context) => StatefulBuilder(
            // 👈 مهم عشان setState يشتغل جوه الـ Dialog
            builder: (context, setStateDialog) {
              return AlertDialog(
                title: Text("Add New Staff"),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: nameCtrl,
                      decoration: InputDecoration(labelText: "Name"),
                    ),
                    TextField(
                      controller: emailCtrl,
                      decoration: InputDecoration(labelText: "Email"),
                    ),
                    DropdownButton<String>(
                      value: role,
                      items:
                          ["Chef", "Cashier", "Waiter"]
                              .map(
                                (r) =>
                                    DropdownMenuItem(value: r, child: Text(r)),
                              )
                              .toList(),
                      onChanged: (val) {
                        setStateDialog(() {
                          role = val!;
                        });
                      },
                    ),
                  ],
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text("Cancel"),
                  ),
                  ElevatedButton(
                    onPressed: () async {
                      for (
                        int i = 0;
                        i < StaffProvider.StaffItems.length;
                        i++
                      ) {
                        final email = StaffProvider.StaffItems[i].email;
                        if (email == emailCtrl.text) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("Error:  email is already used"),
                            ),
                          );
                          return;
                        }
                      }
                      await StaffProvider.addStaffItemToDB(
                        StaffItem(
                          name: nameCtrl.text,
                          email: emailCtrl.text,
                          role: role,
                        ),
                      );

                      Navigator.pop(context);
                    },
                    child: Text("Add"),
                  ),
                ],
              );
            },
          ),
    );
  }

  void deleteStaff(int index) {
    final StaffProvider = context.read<Staff>();
    final itemId = StaffProvider.StaffItems[index].id;
    if (itemId == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Error: Item ID not found")));
      return;
    }
    StaffProvider.DeleteStafftemFromDB(itemId);
  }

  @override
  Widget build(BuildContext context) {
    final StaffProvider = context.watch<Staff>();

    return Scaffold(
      appBar: AppBar(
        title: Text("Manage Staff"),
        backgroundColor: Colors.orange,
      ),
      body: ListView.builder(
        itemCount: StaffProvider.StaffItems.length,
        itemBuilder: (context, index) {
          final staff = StaffProvider.StaffItems[index];
          return Card(
            margin: EdgeInsets.all(10),
            child: ListTile(
              title: Text(
                staff.name,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                "Role: ${staff.name}\nEmail: ${staff.email}",
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: () => deleteStaff(index),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: addStaff,
        child: Icon(Icons.add),
        backgroundColor: Colors.orange,
      ),
    );
  }
}
