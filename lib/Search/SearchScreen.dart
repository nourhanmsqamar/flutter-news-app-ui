import 'package:flutter/material.dart';

import '../widget/SearchItem.dart';

class SearchScreen extends StatelessWidget {
  SearchScreen({super.key});

  final List<String> titles = [
    'Chhattisgarh Polls: Ex Cong MLA Blames TS De...',
    'Chhattisgarh Polls: Ex Cong MLA Blames',
    'Chhattisgarh Polls: Ex Cong MLA Blames',
    'Chhattisgarh Polls: Ex Cong MLA Blames TS',
  ];

  final List<String> authors = [
    'Rana Mohy',
    'Rana Mohy',
    'Rana Mohy',
    'Rana Mohy',
  ];

  final List<String> dates = [
    'May 3, 2023',
    'May 7, 2023',
    'May 12, 2023',
    'May 12, 2023',
  ];

  final List<String> images = [
    'assets/images/search1.png',
    'assets/images/search2.png',
    'assets/images/search3.png',
    'assets/images/search4.png',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,


      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: Text(
          'Search results',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
        child: ListView.builder(
          itemCount: titles.length,
          itemBuilder: (context, index) => SearchItem(
            title: titles[index],
            author: authors[index],
            date: dates[index],
            image: images[index],
          ),
        ),
      ),
    );
  }
}