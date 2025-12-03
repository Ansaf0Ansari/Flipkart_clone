import 'package:flutter/material.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<String> names = [
      "Top Offers",
      "Grocery",
      "Mobiles",
      "Fashion",
      "Electronics",
      "Home",
      "Personal Care",
      "Appliances",
      "Toys & Baby",
      "Furniture",
      "Flights & Hotels",
      "Insurance",
      "Sports",
      "Nutrition & more",
      "Bikes & Cars",
      "Gift Cards",
      "Medicines",
      "Home Services",
      "Sell-Back",
    ];
     
    List<String?> images = [
      "https://cdn-icons-png.flaticon.com/512/5760/5760475.png",
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTNz-Xtj5gABnzz5l9QgsADvzKLpI_tuMjk5g&s",
      "https://etimg.etb2bimg.com/photo/98913352.cms",
      "https://www.theblockart.com/ImageStorage/big/BA2024062024132842297050.jpeg",
      "https://www.pngall.com/wp-content/uploads/1/Electronic.png",
      "https://m.media-amazon.com/images/I/41HLs6fxBHL.jpg",
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT025VX0oMU9-Jrf38ow3FzeVhWGnSySRf1rg&s",
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQveu0Sb3kAVt-bWFHOsMMyJVgp2reWXySNJQ&s",
      "https://t4.ftcdn.net/jpg/05/36/96/93/360_F_536969308_ISujy0XpgP9IjFUHZK2DcBPuPzcAi6lO.jpg",
      "https://www.ubyld.com/cdn/shop/products/bertina-queen-cot-452485.jpg?v=1693669788",
      "https://play-lh.googleusercontent.com/W8rSn1NTEbT-12h_i1JE3_ADWr2nfoyV7RjHoaZHTMl08-4KukVfl8vm10d7Y5MFAk_bEVlrNqjYcBZz0-ad5A",
      "https://img.freepik.com/free-vector/medical-shield-protection-symbol-with-cross-sign_1017-24665.jpg?semt=ais_hybrid&w=740&q=80",
      "https://img.freepik.com/free-photo/sports-tools_53876-138077.jpg",
      "https://getmorevits.com/cdn/shop/files/Bestsellers_Bundle_1L.png?v=1759230073",
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSe1J9NsMbVVgEk1Dw4ng3xbxQEO9axT6wabw&s",
      "https://static.vecteezy.com/system/resources/thumbnails/025/221/870/small/product-discount-voucher-promotion-festive-special-offer-3d-illustration-png.png",
      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSgDghGbGQKp69l_XXqo_IVOEaCMi7iBgkLuZ_eZ-xRaaEgyEdNxCmW11V7MTgtZDwLDVM&usqp=CAU",
      "https://d27vg8jo26ejl7.cloudfront.net/images/partner_registration/ru-service-provider.png",
      "https://c8.alamy.com/comp/2HK8B4N/3d-rendering-of-indian-rupee-notes-inside-a-mobile-phone-2HK8B4N.jpg",
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Container(
              height: 60,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: const BoxDecoration(color: Colors.blue),
              child: Row(
                children: const [
                  Expanded(
                    child: Text(
                      "All Categories",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Icon(Icons.search, color: Colors.white, size: 26),
                ],
              ),
            ),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: names.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  mainAxisSpacing: 22,
                  crossAxisSpacing: 22,
                  childAspectRatio: 0.85,
                ),
                itemBuilder: (context, index) {
                  return Column(
                    children: [
                      Container(
                        height: 70,
                        width: 70,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          shape: BoxShape.circle,
                          image: images[index] != null
                              ? DecorationImage(
                                  image: NetworkImage(images[index]!),
                                  fit: BoxFit.cover,
                                )
                              : null,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        names[index],
                        style: const TextStyle(fontSize: 13),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
