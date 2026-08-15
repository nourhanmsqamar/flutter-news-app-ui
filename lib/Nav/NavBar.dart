import 'package:curved_labeled_navigation_bar/curved_navigation_bar.dart';
import 'package:curved_labeled_navigation_bar/curved_navigation_bar_item.dart';
import 'package:flutter/material.dart';

import '../Home/Home_Screen.dart';
import '../NewsDetail/NewsDetailScreen.dart';
import '../Search/SearchScreen.dart';
import '../SearchInitial/SearchInitialScreen.dart';

class NavBar extends StatefulWidget {
  const NavBar({super.key});

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  int _page = 0;

  // الصفحات اللي هيتنقل بينها الـ Curved Navigation Bar
  final List<Widget> _screens = [
    Home_Screen(),
    SearchInitialScreen(),
    SearchScreen(),
    NewsDetailScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_page],
      bottomNavigationBar: CurvedNavigationBar(
        index: _page,
        items: const [
          CurvedNavigationBarItem(
            child: Icon(Icons.home, color: Colors.white),
            label: 'Home',
            labelStyle: TextStyle(color: Colors.white, fontSize: 12),
          ),
          CurvedNavigationBarItem(
            child: Icon(Icons.search, color: Colors.white),
            label: 'Search',
            labelStyle: TextStyle(color: Colors.white, fontSize: 12),
          ),
          CurvedNavigationBarItem(
            child: Icon(Icons.bookmark_border, color: Colors.white),
            label: 'Saved',
            labelStyle: TextStyle(color: Colors.white, fontSize: 12),
          ),
          CurvedNavigationBarItem(
            child: Icon(Icons.article_outlined, color: Colors.white),
            label: 'Details',
            labelStyle: TextStyle(color: Colors.white, fontSize: 12),
          ),
        ],
        color: const Color(0xff062343), // اللون الكحلي للبار نفسه
        buttonBackgroundColor: Colors.orange, // لون الدائرة المتحركة البارزة (برتقالي)
        backgroundColor: Colors.transparent, // لون خلفية الكيرف
        animationCurve: Curves.easeInOut,
        animationDuration: const Duration(milliseconds: 400),
        onTap: (index) {
          setState(() {
            _page = index;
          });
        },
      ),
    );
  }
}