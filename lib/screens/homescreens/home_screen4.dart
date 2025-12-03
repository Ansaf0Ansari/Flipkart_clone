import 'package:flutter/material.dart';

// TRENDING LIST
Widget trendingList() {
  return SizedBox(
    height: 170,
    child: ListView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.only(left: 16),
      children: [
        trendingItem(
          "https://m.media-amazon.com/images/I/71TPda7cwUL._SX679_.jpg",
          "LapTops",
        ),
        trendingItem(
          "https://rukminim2.flixcart.com/image/480/640/xif0q/hand-messenger-bag/o/i/s/ext-hb-178-11-2-hb-178-handbag-exotic-8-5-original-imahc7m4tnhw5nz9.jpeg?q=90",
          "Handbag",
          h: 150,
          w: 150,
        ),
        trendingItem(
          "https://assets.myntassets.com/w_412,q_30,dpr_3,fl_progressive,f_webp/assets/images/30045424/2024/8/9/01cc86d6-ec43-4cf2-beaa-090ff776d42b1723186909291-Sony-Unisex-Headphones-3681723186908990-11.jpg",
          "Sony Headphones",
        ),
        trendingItem(
          "https://images.meesho.com/images/products/555862908/ywv3u_512.webp?width=512",
          "Shoes",
        ),
        trendingItem(
          "https://www.fastrack.in/dw/image/v2/BKDD_PRD/on/demandware.static/-/Sites-titan-master-catalog/default/dw803d2a14/images/Fastrack/Catalog/38149WM01_1.jpg?sw=600&sh=600",
          "Smartwatch",
        ),
      ],
    ),
  );
}

// RECENT LIST
Widget recentList() {
  return SizedBox(
    height: 90,
    child: ListView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.only(left: 16),
      children: [
        recentItem(
          "https://m.media-amazon.com/images/I/71TPda7cwUL._SX679_.jpg",
        ),
        recentItem("https://gokyo.in/cdn/shop/files/Orange_1.jpg?v=1735298273"),
        recentItem(
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSaRkeClkg9-h_lzorO3hZE57gj1pwVusPv7g&s",
        ),
        recentItem(
          "https://m.media-amazon.com/images/I/71K7Q4FpguL._SX679_.jpg",
        ),
        recentItem(
          "https://content.jdmagicbox.com/comp/def_content_category/cake-decorating-equipment-dealers/cake-decorating-equipment-2-cake-decorating-equipment-dealers-1-w9yh3-250.jpg",
        ),
        recentItem(
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRdmK47pHmCoY9301z4E92xE0iaOisqk5gpMPeWfLo1eEw0oMBflbrqFBcN0lA_cCRhCro",
        ),
      ],
    ),
  );
}

// REUSABLE ITEMS
Widget trendingItem(
  String img,
  String title, {
  double h = 120,
  double w = 120,
}) {
  return Container(
    width: w,
    height: h,
    margin: const EdgeInsets.only(right: 12),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(12),
      image: DecorationImage(image: NetworkImage(img), fit: BoxFit.cover),
    ),
    child: Align(
      alignment: Alignment.bottomCenter,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(6),
        color: Colors.black54,
        child: Text(
          title,
          style: const TextStyle(fontSize: 12, color: Colors.white),
          textAlign: TextAlign.center,
        ),
      ),
    ),
  );
}

Widget recentItem(String img) {
  return Container(
    width: 70,
    margin: const EdgeInsets.only(right: 12),
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(12),
      image: DecorationImage(image: NetworkImage(img), fit: BoxFit.cover),
    ),
  );
}
