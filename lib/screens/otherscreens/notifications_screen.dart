import 'package:flutter/material.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  int tab = 0;

  final List<Map<String, String>> allNotifs = [
    {
      "title": "Your Order has been placed!",
      "subtitle":
          "your purchase of getting soccer gloves has been shipped order now",
      "img": "assets/noti2.png",
    },
    {
      "title": "Your Coins are Expiring!",
      "subtitle":
          "Use them to grab all your favourite products. Extra discounts available.",
      "img": "assets/noti1.png",
    },
    {
      "title": "Atta, Rice, Oil Up to 50% Off!",
      "subtitle": "No min order. Free delivery above ₹600. Shop now.",
      "img": "assets/noti2.png",
    },
    {
      "title": "Up to 60% Off | Headphones & Earphones",
      "subtitle":
          "Wireless, wired, in-ear—pick your favourite at amazing prices.",
      "img": "assets/noti2.png",
    },
    {
      "title": "Exciting discounts are now live. Explore before they're gone!",
      "subtitle":
          "Your shopping experience just got better. Browse through fresh discounts and exciting new arrivals!",
      "img": "assets/noti2.png",
    },
  ];

  Widget tabButton(String text, int value) {
    return GestureDetector(
      onTap: () {
        setState(() {
          tab = value;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 22, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: tab == value ? Colors.blue.shade100 : Colors.transparent,
          border: Border.all(
            color: tab == value ? Colors.blue : Colors.grey.shade400,
          ),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: tab == value ? Colors.blue : Colors.black,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget notifItem(String title, String subtitle, String img) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 15),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.brightness_1, size: 14, color: Colors.blue),
          SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(fontSize: 12, color: Colors.black87),
                ),
              ],
            ),
          ),
          SizedBox(width: 10),
          Container(
            height: 55,
            width: 55,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(8),
              image: DecorationImage(image: AssetImage(img), fit: BoxFit.cover),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    List<Map<String, String>> offerNotifs = [allNotifs[2], allNotifs[3]];

    List<Map<String, String>> currentList = tab == 0 ? allNotifs : offerNotifs;

    return SafeArea(
      child: Scaffold(
        body: ListView(
          padding: EdgeInsets.all(15),
          children: [
            Text(
              "Notification (${currentList.length})",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            Row(
              children: [
                tabButton("All", 0),
                SizedBox(width: 10),
                tabButton("Offers", 1),
              ],
            ),
            SizedBox(height: 20),
            ...currentList.map(
              (e) => notifItem(e["title"]!, e["subtitle"]!, e["img"]!),
            ),
          ],
        ),
      ),
    );
  }
}
