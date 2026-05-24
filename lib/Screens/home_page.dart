import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'profile_screen.dart';
import 'cart_screen.dart';
import '../models/product_models.dart';
import 'product_details_screen.dart';
import 'checkout_screen.dart';
import 'product_listing.dart';
import 'login_screen.dart';

void _handleLogout(BuildContext context) {
   

  Navigator.pushReplacement(
    context,
    MaterialPageRoute(builder: (context) => const LoginScreen()), 
  );
}

class ChanuFashionPage extends StatelessWidget {
  ChanuFashionPage({Key? key}) : super(key: key);

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text("Logout"),
          content: const Text("Are you sure you want to logout?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
              onPressed: () {
                _handleLogout(context);
              },
              child: const Text("Logout", style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFDBB5A),
        elevation: 0,
        centerTitle: false,
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu, color: Colors.black, size: 30),
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
        title: const Text("Chanu Fashion", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        
        actions: [
          const Icon(Icons.search, color: Colors.black, size: 28),
          const SizedBox(width: 15),
          
      
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined, color: Colors.black, size: 28),
            onPressed: () {
              
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const MyCartPage()),
              );
            },
          ),
          const SizedBox(width: 10),
        ],
      ),
      drawer: Drawer(
        child: Column(
          children: [
            UserAccountsDrawerHeader(
              decoration: const BoxDecoration(color: Color(0xFFFDBB5A)),
              currentAccountPicture: const CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.person, size: 50, color: Colors.grey),
              ),
              accountName: const Text("User Name", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
              accountEmail: const Text("user@email.com", style: TextStyle(color: Colors.black54)),
            ),
            ListTile(
              leading: const Icon(Icons.person_outline),
              title: const Text("Profile"),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const ProfilePage())),
            ),
            ListTile(
              leading: const Icon(Icons.category),
              title: const Text("Category"),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const LadiesWearPage())),
            ),
            ListTile(
              leading: const Icon(Icons.shopping_cart_outlined),
              title: const Text("Cart"),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const MyCartPage())),
            ),
            ListTile(
              leading: const Icon(Icons.payment_outlined),
              title: const Text("Checkout"),
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const PaymentPage())),
            ),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.logout, color: Colors.redAccent),
              title: const Text("Log Out", style: TextStyle(color: Colors.redAccent)),
              onTap: () => _showLogoutDialog(context),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 200,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                image: const DecorationImage(
                  image: AssetImage("background.jpeg"),
                  fit: BoxFit.cover,
                ),
              ),
              child: Center(
                child: Text(
                  "Chanu Fashion",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    shadows: [Shadow(color: Colors.black.withOpacity(0.5), blurRadius: 10, offset: const Offset(2, 2))],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12.0),
              
              child: StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance.collection('product').snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    debugPrint("🔥 ERROR: ${snapshot.error}");
                    return const Center(child: Text('Something went wrong'));
                  }
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator(color: Color(0xFFFDBB5A)));
                  }
                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return const Center(child: Text('No products available'));
                  }

                  
                    final List<Product> products = snapshot.data!.docs.map((doc) {
                      final data = doc.data() as Map<String, dynamic>;
                      
                    
                      final rawPrice = data['price']?.toString() ?? '0.00';
                      
                      return Product(
                        title: data['name']?.toString() ?? 'No Name', 
                        
                        price: "LKR $rawPrice", 
                        imageUrl: data['imageUrl']?.toString() ?? '',
                        description: data['description']?.toString() ?? '',
                        isFavorite: data['isFavorite'] ?? false,
                      );
                    }).toList();

                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: products.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 16,
                      childAspectRatio: 0.7,
                    ),
                    itemBuilder: (context, index) => _buildProductCard(context, products[index]),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductCard(BuildContext context, Product product) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => ProductDetailPage(product: product))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(20.0),
                  child: Container(
                    width: double.infinity,
                    color: Colors.grey[200],
                    
                    child: product.imageUrl.startsWith('http')
                        ? Image.network(product.imageUrl, fit: BoxFit.cover, errorBuilder: (c, e, s) => const Icon(Icons.broken_image))
                        : Image.asset('assets/${product.imageUrl}', fit: BoxFit.cover, errorBuilder: (c, e, s) => const Icon(Icons.image_not_supported)),
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                    child: Icon(product.isFavorite ? Icons.favorite : Icons.favorite_border, size: 16, color: product.isFavorite ? Colors.red : Colors.grey),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Text(product.title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
          Text(product.price, style: const TextStyle(fontWeight: FontWeight.w500, color: Colors.grey)),
        ],
      ),
    );
  }
}