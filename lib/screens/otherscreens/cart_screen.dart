import 'package:flutter/material.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  Widget cartItem({
    required String title,
    required String price,
    required String oldPrice,
    required String discount,
    required String imageUrl,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                height: 70,
                width: 70,
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  image: DecorationImage(
                    image: NetworkImage(imageUrl),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(title, style: const TextStyle(fontSize: 16)),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              const Text("Qty: 1"),
              const Icon(Icons.keyboard_arrow_down),
              const SizedBox(width: 20),
              Text(discount, style: const TextStyle(color: Colors.green)),
              const SizedBox(width: 8),
              Text(
                oldPrice,
                style: const TextStyle(
                  decoration: TextDecoration.lineThrough,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                price,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            "4 offers applied · 2 offers available",
            style: TextStyle(color: Colors.green),
          ),
          const SizedBox(height: 10),
          Row(
            children: const [
              Icon(Icons.bookmark_border),
              SizedBox(width: 6),
              Text("Save for later"),
              Spacer(),
              Icon(Icons.delete_outline),
              SizedBox(width: 6),
              Text("Remove"),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                "My Cart",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
            ),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: const [
                  Expanded(
                    child: Center(
                      child: Text(
                        "Flipkart (6)",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Center(
                      child: Text("Grocery", style: TextStyle(fontSize: 18)),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),

            Container(
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: Row(
                children: [
                  const Icon(Icons.location_on_outlined),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "Deliver to: ANSAF ANSARI, 673631",
                          style: TextStyle(fontSize: 16),
                        ),
                        SizedBox(height: 4),
                        Text(
                          " FEROKE",
                          style: TextStyle(color: Colors.grey),
                        ),
                      ],
                    ),
                  ),
                  Text("Change", style: TextStyle(color: Colors.blue)),
                ],
              ),
            ),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  cartItem(
                    title: "KETCH Full Sleeve Solid Men Jacket",
                    price: "₹1,199",
                    oldPrice: "₹3,149",
                    discount: "61% Off",
                    imageUrl:
                        "https://rukminim2.flixcart.com/image/480/640/xif0q/jacket/l/n/n/m-no-khjk000125-ketch-original-imagv4wggkv4sffr.jpeg?q=90",
                  ),
                  cartItem(
                    title: "WALLSTICK 72 cm Life Quotes",
                    price: "₹169",
                    oldPrice: "₹699",
                    discount: "75% Off",
                    imageUrl:
                        "https://m.media-amazon.com/images/I/814azirmO-L.jpg",
                  ),
                   cartItem(
                    title: "Cockatoo Football boots ",
                    price: "₹1,399",
                    oldPrice: "₹2,699",
                    discount: "80% Off",
                    imageUrl:
                        "https://www.cockatooindia.com/cdn/shop/files/1_38823b48-e199-41a1-8840-cd517b26bdc5.png?v=1737374168",
                  ),
                ],
              ),
            ),

            Container(
              padding: const EdgeInsets.all(16),
              color: Colors.white,
              child: Row(
                children: [
                  const Text(
                    "₹2,768",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 15,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.orange,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Text(
                      "Place order",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
