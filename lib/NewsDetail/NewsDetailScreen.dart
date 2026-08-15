import 'package:flutter/material.dart';

class NewsDetailScreen extends StatelessWidget {
  const NewsDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        leading: Padding(
          padding: const EdgeInsets.only(left: 8.0),
          child: CircleAvatar(
            backgroundColor: Colors.white,
            child: IconButton(
              icon: Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 18),
              onPressed: () {
                Navigator.pop(context);
              },
            ),
          ),
        ),
        title: Text(
          'News Detail',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.bookmark_border, color: Colors.black),
            ),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(
                  'assets/images/banner2.png',
                  width: double.infinity,
                  height: 220,
                  fit: BoxFit.cover,
                ),
              ),
              SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Rana Mohy',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  Row(
                    children: [
                      Icon(Icons.favorite_border, size: 18),
                      SizedBox(width: 4),
                      Text(
                        '204',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 8),
              Text(
                '8 min read . Updated: 12 Jun 2024, 11:38 PM IST',
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
              SizedBox(height: 10),
              Text(
                "India vs USA Highlights: Suryakumar Yadav's stunning half-century lead IND to T20 World Cup 2024 Super 8 stage",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  height: 1.3,
                ),
              ),
              SizedBox(height: 16),
              Text(
                'Xiaomi India has denied exiting the offline market for smart TV sales. The rebuttal comes in response to a claim made by Super Plastronics Pvt Ltd chief executive officer, Avneet Singh Marwah, that Xiaomi had closed its offline television sales last year, apparently because it had ceased to serve as a viable business option.',
                style: TextStyle(color: Colors.grey.shade700, height: 1.5),
              ),
              SizedBox(height: 12),
              Text(
                'In a statement shared with FE over email, a company spokesperson said that, "Xiaomi has a strong retail presence across multiple offline channels besides Mi stores and Mi Homes including multi-brand stores, Mi Preferred Partners as well as large format stores like Reliance, Vijay Sales, Poorvika, Sangeetha, etc," adding that brick-and-mortar channels have been contributing to 50 percent of its smart TV sales in the country.',
                style: TextStyle(color: Colors.grey.shade700, height: 1.5),
              ),
              SizedBox(height: 12),
              Text(
                'Underscoring the importance of offline to showcase "the superior quality of Xiaomi smart TVs, and compare it with other marginal, fragmented players," the spokesperson reiterated that Xiaomi will continue to strengthen its offline business across all categories, smart TVs included, giving the best experience and choices across channels to its customers.',
                style: TextStyle(color: Colors.grey.shade700, height: 1.5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}