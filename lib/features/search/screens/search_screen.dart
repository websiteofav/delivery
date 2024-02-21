import 'package:flutter/material.dart';

class SearchScreen extends StatelessWidget {
  static const String routeName = "search_screen";
  final String searchQuery;
  const SearchScreen({super.key, required this.searchQuery});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text(searchQuery)));
  }
}
