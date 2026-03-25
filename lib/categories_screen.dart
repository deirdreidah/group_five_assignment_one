import 'package:flutter/material.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  String selectedCategory = "All";

  final Map<String, List<String>> categoryData = {
    "Education": ["Math", "English", "Science"],
    "Tech": ["Flutter", "Python", "Laravel"],
    "Sports": ["Football", "Volleyball", "Netball"],
  };

  List<String> get filteredItems {
    if (selectedCategory == "All") {
      return categoryData.values.expand((items) => items).toList();
    }
    return categoryData[selectedCategory] ?? [];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Categories - $selectedCategory"),
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Text(
                "Category",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.list),
              title: const Text("All"),
              onTap: () {
                setState(() {
                  selectedCategory = "All";
                });
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.school),
              title: const Text("Education"),
              onTap: () {
                setState(() {
                  selectedCategory = "Education";
                });
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.computer),
              title: const Text("Tech"),
              onTap: () {
                setState(() {
                  selectedCategory = "Tech";
                });
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.sports_soccer),
              title: const Text("Sports"),
              onTap: () {
                setState(() {
                  selectedCategory = "Sports";
                });
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
      body: ListView.builder(
        itemCount: filteredItems.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.label),
            title: Text(filteredItems[index]),
          );
        },
      ),
    );
  }
}