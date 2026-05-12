import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:hacker_new_reader/widget/hacker_news_button.dart';
import 'package:http/http.dart' as http;

class HackerNewsScreen extends StatefulWidget {
  const HackerNewsScreen({super.key});

  @override
  State<HackerNewsScreen> createState() => _HackerNewsScreenState();
}

class _HackerNewsScreenState extends State<HackerNewsScreen> {
  List stories = [];

  @override
  void initState() {
    super.initState();
    fetchNews();
  }

  Future<void> fetchNews() async {
    try {
      final idsResponse = await http.get(
        Uri.parse("https://hacker-news.firebaseio.com/v0/topstories.json"),
      );

      final ids = jsonDecode(idsResponse.body);

      List first10Ids = ids.take(30).toList();

      List fetchedStories = [];

      for (var id in first10Ids) {
        final storyResponse = await http.get(
          Uri.parse("https://hacker-news.firebaseio.com/v0/item/$id.json"),
        );

        final storyData = jsonDecode(storyResponse.body);

        fetchedStories.add(storyData);
      }

      setState(() {
        stories = fetchedStories;
      });
    } catch (e) {
      debugPrint("Error: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 207, 205, 205),
      appBar: AppBar(
        backgroundColor: const Color.fromRGBO(255, 102, 0, 1),
        title: Container(
          padding: const EdgeInsets.only(top: 6),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Hacker News",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  letterSpacing: -1,
                  fontSize: 22,
                ),
              ),
              Row(
                children: [
                  HackerNewsButton(buttonText: "news"),
                  const SizedBox(width: 6.7),
                  HackerNewsButton(buttonText: "past"),
                  const SizedBox(width: 6.7),
                  HackerNewsButton(buttonText: "comments"),
                  const SizedBox(width: 6.7),
                  HackerNewsButton(buttonText: "ask"),
                  const SizedBox(width: 6.7),
                  HackerNewsButton(buttonText: "show"),
                  const SizedBox(width: 6.7),
                  HackerNewsButton(buttonText: "job"),
                  const SizedBox(width: 6.7),
                  HackerNewsButton(buttonText: "submit"),
                  const SizedBox(width: 6.7),
                ],
              ),
            ],
          ),
        ),

        actions: [
          TextButton(
            onPressed: () {
              Navigator.pushNamed(context, "/loginpage");
            },
            child: Text(
              "Login",
              style: TextStyle(
                color: Colors.black,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
      body: stories.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: stories.length,
              itemBuilder: (context, index) {
                final story = stories[index];

                return ListTile(
                  title: Text(
                    "${index + 1}. ${story["title"] ?? "No Title"}",
                    style: TextStyle(
                      color: Color.fromARGB(255, 0, 0, 0),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(
                    "By: ${story["by"] ?? "Unknown"}",
                    style: TextStyle(color: Color.fromARGB(255, 35, 34, 34)),
                  ),
                );
              },
            ),
    );
  }
}
