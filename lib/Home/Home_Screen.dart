import 'package:flutter/material.dart';

import '../Core/custom_app_bar.dart';
import '../widget/HomeItem.dart';

class Home_Screen extends StatelessWidget {
  Home_Screen({super.key});

  final List<String> categories = ['All', 'Politic', 'Sport', 'Education'];

  final List<String> images = [
    'assets/images/home1.png',
    'assets/images/home1.png',
    'assets/images/home1.png',
    'assets/images/home1.png',
  ];

  final List<String> authors = [
    'Rana Mohy',
    'Rana Mohy',
    'Rana Mohy',
    'Rana Mohy',
  ];

  final List<String> titles = [
    'Chhattisgarh Polls: Ex Cong MLA Blames TS Deo For Losing Power',
    'Chhattisgarh Polls: Ex Cong MLA Blames TS Deo For Losing Power',
    'CM Announcement: Rajasthan BJP Chief on Delay in Govt Formation',
    'CM Announcement LIVE: BJP Legislative Party Meeting for Chhattisgarh Tomorrow',
  ];

  final List<String> dates = [
    'June 13,2024',
    'June 12,2024',
    'June 11,2024',
    'June 10,2024',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: custom_app_bar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Breaking News
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Breaking News',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  Text(
                    'Show More',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff2C57F0),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),

              // Banner Image مع كيرف بسيط
              ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.asset(
                  "assets/images/banner.png",
                  width: double.infinity,
                  height: 140,
                  fit: BoxFit.cover,
                ),
              ),

              SizedBox(height: 15),

              // 2. Categories Horizontal Bar
              SizedBox(
                height: 38,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  itemBuilder: (context, index) {
                    bool isSelected = index == 0;
                    return Container(
                      margin: EdgeInsets.only(right: 8),
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: isSelected ? Colors.orange : Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isSelected ? Colors.orange : Colors.black,
                        ),
                      ),
                      child: Text(
                        categories[index],
                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.black,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    );
                  },
                ),
              ),

              SizedBox(height: 15),

              // 3. News For You Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'News For You',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  Text(
                    'Show More',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Color(0xff2C57F0),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),

              // 4. List of News Items inside SizedBox
              SizedBox(
                height: 400,
                child: ListView.builder(
                  itemCount: images.length,
                  itemBuilder: (context, index) => HomeItem(
                    image: images[index],
                    author: authors[index],
                    title: titles[index],
                    date: dates[index],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}