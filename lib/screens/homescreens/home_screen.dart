import 'package:flutter/material.dart';
import 'home_screen2.dart';
import 'home_screen3.dart';
import 'home_screen4.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isGrocery = false;
  bool brandMall = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              topToggleButtons(
                isGrocery,
                () {
                  setState(() => isGrocery = false);
                },
                () {
                  setState(() => isGrocery = true);
                },
              ),

              brandMallAndSearch(
                brandMall,
                () => setState(() => brandMall = !brandMall),
                context,
              ),

              bannerSection(),

              horizontalIconsSection(),

              const SizedBox(height: 20),

              dealsSection(),

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Text(
                  "Trending Items",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),

              trendingList(),

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Text(
                  "Recently Viewed Stores",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),

              recentList(),
            ],
          ),
        ),
      ),
    );
  }
}
