import 'package:flutter/material.dart';

// BANNER
Widget bannerSection() {
  return Container(
    margin: const EdgeInsets.all(16),
    height: 160,
    decoration: BoxDecoration(
      color: Colors.blue.shade100,
      borderRadius: BorderRadius.circular(12),
      image: const DecorationImage(
        image: NetworkImage(
          "https://impressivetimes.com/wp-content/uploads/2025/09/THE-IMPRESSIVE-TIMES-52.jpg",
        ),
        fit: BoxFit.cover,
      ),
    ),
  );
}

// ICONS ROW
Widget horizontalIconsSection() {
  return SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    padding: const EdgeInsets.symmetric(horizontal: 12),
    child: Row(
      children: [
        iconItem("SuperCoin", Icons.bolt),
        iconItem("Coupons", Icons.card_giftcard),
        iconItem("Plus", Icons.workspace_premium),
        iconItem("Credit", Icons.credit_card),
        iconItem("Group Buy", Icons.people),
        iconItem("More", Icons.more_horiz),
      ],
    ),
  );
}

Widget iconItem(String title, IconData icon) {
  return Padding(
    padding: const EdgeInsets.only(right: 22),
    child: Column(
      children: [
        Container(
          height: 50,
          width: 50,
          decoration: BoxDecoration(
            color: Colors.grey.shade300,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 28),
        ),
        const SizedBox(height: 6),
        Text(title, style: const TextStyle(fontSize: 12)),
      ],
    ),
  );
}

// DEALS ROW
Widget dealsSection() {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    children: [
      laptopDealsCard(),
      cardItem(
        "₹75 Off",
        imageUrl:
            "https://hybrid.co.id/wp-content/uploads/2022/09/f7cf14419945b6766cbf9001ada1965f_Apple-iPhone-14-Pro-iPhone-14-Pro-Max-silver-220907.jpg",
      ),
      cardItem(
        "Smartwatch",
        imageUrl:
            "https://www.jiomart.com/images/product/original/494352465/titan-zeal-smartwatch-black-black-mesh-digital-o494352465-p608203027-0-202402271600.jpeg",
      ),
    ],
  );
}

// REUSABLE CARDS
Widget laptopDealsCard() {
  return Container(
    height: 120,
    width: 160,
    margin: const EdgeInsets.only(top: 10),
    decoration: BoxDecoration(
      color: Colors.grey.shade300,
      borderRadius: BorderRadius.circular(12),
      image: const DecorationImage(
        image: NetworkImage(
          "https://www.v5itsolution.in/wp-content/uploads/2023/05/gs-min-1.png",
        ),
        fit: BoxFit.cover,
      ),
    ),
    alignment: Alignment.bottomCenter,
    child: Container(
      padding: const EdgeInsets.all(4),
      color: Colors.black54,
      child: const Text(
        "Laptop Deals",
        style: TextStyle(fontSize: 12, color: Colors.white),
        textAlign: TextAlign.center,
      ),
    ),
  );
}

Widget cardItem(String title, {String? imageUrl}) {
  return Container(
    height: 120,
    width: 100,
    margin: const EdgeInsets.only(top: 10),
    decoration: BoxDecoration(
      color: Colors.grey.shade300,
      borderRadius: BorderRadius.circular(12),
      image: imageUrl != null
          ? DecorationImage(image: NetworkImage(imageUrl), fit: BoxFit.cover)
          : null,
    ),
    alignment: Alignment.bottomCenter,
    child: Container(
      padding: const EdgeInsets.all(6),
      color: Colors.black54,
      child: Text(
        title,
        style: const TextStyle(fontSize: 13, color: Colors.white),
        textAlign: TextAlign.center,
      ),
    ),
  );
}
