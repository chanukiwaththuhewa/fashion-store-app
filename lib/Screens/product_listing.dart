import 'package:flutter/material.dart';


class Products {
  final String title;
  final String price;
  final String imageUrl;
  final String description;
  final bool isFavorite;

  Products({
    required this.title,
    required this.price,
    required this.imageUrl,
    required this.description,
    this.isFavorite = false,
  });
}

class LadiesWearPage extends StatelessWidget {
  const LadiesWearPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    
    final List<Products> items = [
      Products(
        title: 'Cotton Shirt',
        price: 'LKR 1100',
        imageUrl: 'assets/cotton_blouse.png',
        description: "Turn heads with this stylish red women’s T-shirt, designed for both comfort and confidence. Made from soft, breathable fabric with a flattering fit.",
        isFavorite: true,
      ),
      Products(
        title: 'Short Frock',
        price: 'LKR 2200',
        imageUrl: 'assets/short_frock.png',
        description: "A trendy and lightweight short frock, perfect for sunny days and casual outings.",
      ),
      Products(
        title: 'Long Frock',
        price: 'LKR 4500',
        imageUrl: 'assets/long_frock.png',
        description: "Elegant long frock with a flowing design, ideal for evening parties and special occasions.",
      ),
      Products(
        title: 'Short Skirt',
        price: 'LKR 1200',
        imageUrl: 'assets/short_skirt.png',
        description: "Versatile short skirt that pairs perfectly with any casual top for a chic look.",
      ),
      Products(
        title: 'Casual Shorts',
        price: 'LKR 2500',
        imageUrl: 'assets/casual_shorts.png',
        description: "Comfortable and durable casual shorts, a must-have for your weekend wardrobe.",
      ),
      Products(
        title: 'Denim Trouser',
        price: 'LKR 6500',
        imageUrl: 'assets/denim_trouser.png',
        description: "High-quality denim trousers with a classic fit that never goes out of style.",
        isFavorite: true,
      ),
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Colors.black, size: 28),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Ladie’s Wear",
          style: TextStyle(
            color: Colors.black,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.black, size: 28),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined, color: Colors.black, size: 28),
            onPressed: () {},
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 10.0),
            child: Text(
              "Designed to make your feel confident, comfortable, and beautifully you.",
              style: TextStyle(
                fontSize: 14,
                color: Colors.black87,
                height: 1.4,
              ),
            ),
          ),

          
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              itemCount: items.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 25,
                childAspectRatio: 0.72, 
              ),
              itemBuilder: (context, index) {
                return _buildProductCard(context, items[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  
  Widget _buildProductCard(BuildContext context, Products product) {
    return GestureDetector(
      onTap: () {
        
      },
      child: Column(
        children: [
          
          Expanded(
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(20.0),
                  child: Container(
                    width: double.infinity,
                    color: const Color(0xFFF5F5F5),
                    child: Image.asset(
                      product.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) =>
                          const Icon(Icons.broken_image, size: 50, color: Colors.grey),
                    ),
                  ),
                ),
                
                Positioned(
                  top: 10,
                  right: 10,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.female,
                      size: 14,
                      color: Colors.pinkAccent,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          
          Text(
            product.title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: Colors.black,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            product.price,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}