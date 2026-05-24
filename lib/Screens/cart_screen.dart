import 'package:flutter/material.dart';
import '../models/product_models.dart';
import 'checkout_screen.dart';
import '../models/cart_manager.dart'; 

class MyCartPage extends StatefulWidget {
  const MyCartPage({Key? key}) : super(key: key);

  @override
  State<MyCartPage> createState() => _MyCartPageState();
}

class _MyCartPageState extends State<MyCartPage> {
  
  List<CartItem> get items => CartManager.instance.items;
  double deliveryFee = 350.0;

  double get subTotal => items.fold(0, (sum, item) => sum + (item.price * item.quantity));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFFFDBB5A),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Color(0xFF333333), size: 30),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("My Cart", style: TextStyle(color: Colors.black, fontSize: 28, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: items.isEmpty
          ? const Center(child: Text("Your cart is empty", style: TextStyle(fontSize: 18)))
          : Column(
              children: [
                Expanded(
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    itemCount: items.length,
                    separatorBuilder: (context, index) => const Divider(thickness: 1, color: Colors.grey),
                    itemBuilder: (context, index) {
                      final item = items[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                        child: Row(
                          children: [
                            
                            ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: Container(
                                height: 80,
                                width: 80,
                                color: Colors.grey[200],
                                child: item.image.startsWith('http')
                                    ? Image.network(item.image, fit: BoxFit.cover, errorBuilder: (c, e, s) => const Icon(Icons.broken_image))
                                    : Image.asset('assets/${item.image}', fit: BoxFit.cover, errorBuilder: (c, e, s) => const Icon(Icons.image_not_supported)),
                              ),
                            ),
                            const SizedBox(width: 15),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(item.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                                  Text("LKR ${item.price.toInt()}", style: const TextStyle(fontWeight: FontWeight.bold)),
                                ],
                              ),
                            ),
                            Container(
                              decoration: BoxDecoration(color: Colors.grey[300], borderRadius: BorderRadius.circular(12)),
                              child: Row(
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.remove, size: 18),
                                    onPressed: () => setState(() { if (item.quantity > 1) item.quantity--; }),
                                  ),
                                  Text(item.quantity.toString().padLeft(2, '0'), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                                  IconButton(
                                    icon: const Icon(Icons.add, size: 18),
                                    onPressed: () => setState(() => item.quantity++),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete_outline, color: Colors.red, size: 28),
                              onPressed: () => setState(() => CartManager.instance.removeItem(index)),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(25),
                  decoration: const BoxDecoration(color: Colors.white, border: Border(top: BorderSide(color: Colors.black12))),
                  child: Column(
                    children: [
                      const Text("Order Summary", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                      _summaryRow("Sub Total", subTotal),
                      _summaryRow("Delivery fee", deliveryFee),
                      const Divider(thickness: 1),
                      _summaryRow("Total", subTotal + deliveryFee, isTotal: true),
                      const SizedBox(height: 10),
                      SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton(
                          
                          onPressed: items.isEmpty ? null : () {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => const PaymentPage()));
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFDBB5A),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                            disabledBackgroundColor: Colors.grey[300],
                          ),
                          child: const Text("Check Out", style: TextStyle(color: Colors.black, fontSize: 22, fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  Widget _summaryRow(String label, double value, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 20, fontWeight: isTotal ? FontWeight.bold : FontWeight.w600)),
        
        Text("LKR ${value.toStringAsFixed(2)}", 
          style: TextStyle(fontSize: 20, fontWeight: isTotal ? FontWeight.bold : FontWeight.w600)
        ),
        ],
      ),
    );
  }
}