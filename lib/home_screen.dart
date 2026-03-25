import 'package:flutter/material.dart';
import 'article_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<Map<String, String>> articles = const [
    {
      "title": "Our group work",
      "content": "This work is to show multi-level navigation."
    },
    {
      "title": "The members",
      "content": "We are five members in the group."
    },
    {
      "title": "Bottom navigation",
      "content": "This is the bar at the bottom of the app screen that let's users switch to different pages or screens."
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Home - News Articles"),
      ),
      body: ListView.builder(
        itemCount: articles.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: const Icon(Icons.article),
            title: Text(articles[index]["title"]!),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ArticleDetailScreen(
                    title: articles[index]["title"]!,
                    content: articles[index]["content"]!,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}