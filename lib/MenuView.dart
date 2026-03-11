import 'package:cafe/Methods/MenuItem.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cafe/Methods/Menu.dart';

class MenuPage extends StatefulWidget {
  @override
  _MenuPageState createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);

    Future.microtask(() => context.read<Menu>().fetchMenu());
  }

  @override
  Widget build(BuildContext context) {
    final menuProvider = context.watch<Menu>();
    final cardProvider = context.watch<MenuCard>();

    // فلترة كل كاتيجوري
    final mainItems =
        menuProvider.menuItems
            .where((item) => item.category?.toLowerCase() == "main")
            .toList();
    final drinksItems =
        menuProvider.menuItems
            .where((item) => item.category?.toLowerCase() == "drink")
            .toList();
    final snacksItems =
        menuProvider.menuItems
            .where((item) => item.category?.toLowerCase() == "snack")
            .toList();

    Widget buildMenuList(List items) {
      return ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return Card(
            margin: EdgeInsets.all(10),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            elevation: 4,
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.teal[100],
                child: Icon(Icons.fastfood, color: Colors.teal),
              ),
              title: Text(
                item.name,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text("${item.description}\nCategory: ${item.category}"),
              isThreeLine: true,
              trailing: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "${item.price} EGP",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.teal,
                      ),
                    ),
                    IconButton(
                      icon: Icon(Icons.add_shopping_cart, color: Colors.teal),
                      onPressed: () {
                        cardProvider.listcard(item, index);

                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("${item.name} added to cart")),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text("Menu"),
        backgroundColor: Colors.teal,
        bottom: TabBar(
          controller: _tabController,
          tabs: [Tab(text: "Main"), Tab(text: "Drinks"), Tab(text: "Snacks")],
        ),
        actions: [
          IconButton(
            onPressed: () {
              showSearch(context: context, delegate: search());
            },
            icon: Icon(Icons.search, size: 30),
          ),
        ],
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          buildMenuList(mainItems),
          buildMenuList(drinksItems),
          buildMenuList(snacksItems),
        ],
      ),
    );
  }
}

class search extends SearchDelegate {
  @override
  List<Widget>? buildActions(BuildContext context) {
    return [
      IconButton(
        icon: Icon(Icons.clear),
        onPressed: () {
          query = '';
        },
      ),
    ];
  }

  @override
  Widget? buildLeading(BuildContext context) {
    return IconButton(
      icon: Icon(Icons.arrow_back),
      onPressed: () {
        close(context, null);
      },
    );
  }

  @override
  Widget buildResults(BuildContext context) {
    final menuProvider = context.read<Menu>();
    final cardProvider = context.read<MenuCard>();
    final results =
        menuProvider.menuItems
            .where(
              (item) =>
                  item.name.toLowerCase().contains(query.toLowerCase()) ||
                  item.description.toLowerCase().contains(query.toLowerCase()),
            )
            .toList();

    return ListView.builder(
      itemCount: results.length,
      itemBuilder: (context, index) {
        final item = results[index];
        return Card(
          margin: EdgeInsets.all(10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          elevation: 4,
          child: ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.teal[100],
              child: Icon(Icons.fastfood, color: Colors.teal),
            ),
            title: Text(
              item.name,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text("${item.description}\nCategory: ${item.category}"),
            isThreeLine: true,
            trailing: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "${item.price} EGP",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal,
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.add_shopping_cart, color: Colors.teal),
                    onPressed: () {
                      cardProvider.listcard(item, index);

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text("${item.name} added to cart")),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    final menuProvider = context.read<Menu>();
    final cardProvider = context.read<MenuCard>();
    if (query.isEmpty) {
      return Center(child: Text("Search Menu Items"));
    } else {
      final suggestions =
          menuProvider.menuItems
              .where(
                (item) =>
                    item.name.toLowerCase().contains(query.toLowerCase()) ||
                    item.description.toLowerCase().contains(
                      query.toLowerCase(),
                    ),
              )
              .toList();

      return ListView.builder(
        itemCount: suggestions.length,
        itemBuilder: (context, index) {
          final item = suggestions[index];
          return InkWell(
            onTap: () {
              query = item.name;
              showResults(context);
            },
            child: Card(
              margin: EdgeInsets.all(10),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              elevation: 4,
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Colors.teal[100],
                  child: Icon(Icons.fastfood, color: Colors.teal),
                ),
                title: Text(
                  item.name,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  "${item.description}\nCategory: ${item.category}",
                ),
                isThreeLine: true,
                trailing: SingleChildScrollView(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "${item.price} EGP",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.teal,
                        ),
                      ),
                      IconButton(
                        icon: Icon(Icons.add_shopping_cart, color: Colors.teal),
                        onPressed: () {
                          cardProvider.listcard(item, index);

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("${item.name} added to cart"),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      );
    }
  }
}

class MenuCard extends ChangeNotifier {
  List<MenuItem> orderItem = [];
  Map<int, int> itemQuantities = {}; // key = item.id

  void listcard(MenuItem m, int i) {
    if (!orderItem.any((item) => item.id == m.id)) {
      orderItem.add(m);
      print("================================================");
      print("Item added: ${m.id}");
    }
    // خلي الـ id مفتاح في الـ itemQuantities
    itemQuantities[m.id!] = (itemQuantities[m.id!] ?? 0) + 1;

    notifyListeners();
  }
}
