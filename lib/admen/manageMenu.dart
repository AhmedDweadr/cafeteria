import 'package:cafe/Methods/MenuItem.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cafe/Methods/Menu.dart';

class ManageMenuPage extends StatefulWidget {
  @override
  _ManageMenuPageState createState() => _ManageMenuPageState();
}

class _ManageMenuPageState extends State<ManageMenuPage> {
  @override
  void initState() {
    super.initState();
    // استدعاء الـ API أول ما الصفحة تفتح
    // باستخدام Future.microtask لضمان أن الـ context جاهز
    // يعنى bulild تم استدعاؤه
    Future.microtask(() => context.read<Menu>().fetchMenu());
  }

  void addMenuItem() {
    final menuProvider = context.read<Menu>();

    TextEditingController nameCtrl = TextEditingController();
    TextEditingController priceCtrl = TextEditingController();
    TextEditingController DescriptionCtrl = TextEditingController();

    String category = "main";

    showDialog(
      context: context,
      builder:
          (context) => StatefulBuilder(
            // 👈 مهم عشان setState يشتغل جوه الـ Dialog
            builder: (context, setStateDialog) {
              return AlertDialog(
                title: Text("Add New Item"),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: nameCtrl,
                      decoration: InputDecoration(labelText: "Item Name"),
                    ),
                    TextField(
                      controller: DescriptionCtrl,
                      decoration: InputDecoration(labelText: "Description"),
                    ),
                    TextField(
                      controller: priceCtrl,
                      decoration: InputDecoration(labelText: "Price"),
                      keyboardType: TextInputType.number,
                    ),
                    DropdownButton<String>(
                      value: category,
                      items:
                          ["main", "snack", "drink"]
                              .map(
                                (cat) => DropdownMenuItem(
                                  value: cat,
                                  child: Text(cat),
                                ),
                              )
                              .toList(),
                      onChanged: (val) {
                        setStateDialog(() {
                          category = val!;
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
                      MenuItem newItem = MenuItem(
                        name: nameCtrl.text,
                        description: DescriptionCtrl.text,
                        price: double.tryParse(priceCtrl.text) ?? 0.0,
                        category: category.toLowerCase(),
                      );

                      await menuProvider.addMenuItemToDB(newItem);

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

  void editMenuItem(int index) {
    final menuProvider = context.read<Menu>();
    final menuItems = menuProvider.menuItems;
    TextEditingController nameCtrl = TextEditingController(
      text: menuItems[index].name,
    );
    TextEditingController priceCtrl = TextEditingController(
      text: menuItems[index].price.toString(),
    );
    TextEditingController DescriptionCtrl = TextEditingController(
      text: menuItems[index].description.toString(),
    );

    List<String> categories = ["main", "drink", "snack"];

    String category = menuItems[index].category!;

    print("++++++++++++++++++++++++++++++++++++++++");
    print(category);

    showDialog(
      context: context,
      builder:
          (context) => StatefulBuilder(
            // 👈 مهم عشان setState يشتغل جوه الـ Dialog
            builder: (context, setStateDialog) {
              return AlertDialog(
                title: Text("Edit Item"),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: nameCtrl,
                      decoration: InputDecoration(labelText: "Item Name"),
                    ),
                    TextField(
                      controller: DescriptionCtrl,
                      decoration: InputDecoration(labelText: "Description"),
                    ),
                    TextField(
                      controller: priceCtrl,
                      decoration: InputDecoration(labelText: "Price"),
                      keyboardType: TextInputType.number,
                    ),
                    DropdownButton<String>(
                      value: category.toLowerCase(),
                      items:
                          categories
                              .map(
                                (cat) => DropdownMenuItem(
                                  value: cat,
                                  child: Text(cat),
                                ),
                              )
                              .toList(),
                      onChanged: (val) {
                        setStateDialog(() {
                          category = val!;
                        });
                      },
                    ),
                  ],
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text("Cancel"),
                  ),
                  ElevatedButton(
                    onPressed: () async {
                      final itemId = menuItems[index].id;

                      MenuItem newItem = MenuItem(
                        name: nameCtrl.text,
                        description: DescriptionCtrl.text,
                        price: double.tryParse(priceCtrl.text) ?? 0.0,
                        category: category.toLowerCase(),
                        id: itemId,
                      );

                      await menuProvider.EditMenuItemToDB(newItem);
                      // بعد التعديل، نحدث القائمة
                      Navigator.pop(context);
                    },
                    child: Text("Save"),
                  ),
                ],
              );
            },
          ),
    );
  }

  void deleteMenuItem(int index) {
    final menuProvider = context.read<Menu>();
    final menuItems = menuProvider.menuItems;

    final itemId = menuItems[index].id;
    menuProvider.DeleteMenuItemFromDB(itemId!);
  }

  @override
  Widget build(BuildContext context) {
    final menuProvider = context.watch<Menu>();
    return Scaffold(
      appBar: AppBar(title: Text("Manage Menu"), backgroundColor: Colors.green),
      body: ListView.builder(
        itemCount: menuProvider.menuItems.length,
        itemBuilder: (context, index) {
          final item = menuProvider.menuItems[index];
          var Category = null;
          if (item.Cid == 1) {
            Category = "Main";
          }
          if (item.Cid == 2) {
            Category = "Snack";
          }
          if (item.Cid == 3) {
            Category = "Drink";
          }
          return Card(
            margin: EdgeInsets.all(10),
            child: ListTile(
              title: Text(
                item.name,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text("Price: ${item.price} EGP\nCategory: ${Category}"),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: Icon(Icons.edit, color: Colors.blue),
                    onPressed: () => editMenuItem(index),
                  ),
                  IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: () => deleteMenuItem(index),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: addMenuItem,
        child: Icon(Icons.add),
        backgroundColor: Colors.green,
      ),
    );
  }
}
