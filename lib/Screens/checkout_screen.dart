import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class PaymentPage extends StatefulWidget {
  const PaymentPage({Key? key}) : super(key: key);

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  
  String selectedDay = "20";
  String selectedMonth = "February";
  String selectedYear = "2018";

  
  final TextEditingController _cardNumberController = TextEditingController();
  final TextEditingController _cvcController = TextEditingController();
  final TextEditingController _cardHolderController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _zipCodeController = TextEditingController();

  bool _isLoading = false;

  @override
  void dispose() {
    
    _cardNumberController.dispose();
    _cvcController.dispose();
    _cardHolderController.dispose();
    _addressController.dispose();
    _mobileController.dispose();
    _zipCodeController.dispose();
    super.dispose();
  }

  
  Future<void> _submitOrder() async {
    
    if (_addressController.text.trim().isEmpty ||
        _mobileController.text.trim().isEmpty ||
        _zipCodeController.text.trim().isEmpty ||
        _cardNumberController.text.trim().isEmpty ||
        _cvcController.text.trim().isEmpty ||
        _cardHolderController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill in all fields")),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    try {
      
      Map<String, dynamic> orderData = {
        "totalAmount": 200.0,
        "createdAt": FieldValue.serverTimestamp(),
        "shippingAddress": _addressController.text.trim(),
        "mobileNumber": _mobileController.text.trim(),
        "zipCode": _zipCodeController.text.trim(),
        "paymentDetails": {
          "cardHolderName": _cardHolderController.text.trim(),
          
          
          "cardNumberMasked": _cardNumberController.text.trim().length > 4 
              ? "...${_cardNumberController.text.trim().substring(_cardNumberController.text.trim().length - 4)}"
              : "****", 
          "expirationDate": "$selectedDay-$selectedMonth-$selectedYear",
        },
        "orderStatus": "Pending",
      };

      
      await FirebaseFirestore.instance.collection('orders').add(orderData);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Order Completed Successfully!")),
        );
        Navigator.pop(context); 
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Failed to save order: $e")),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFFFDBB5A),
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new, color: Color(0xFF333333), size: 30),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Payment",
          style: TextStyle(
            color: Colors.black,
            fontSize: 28,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 30.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.network(
                'https://upload.wikimedia.org/wikipedia/commons/thumb/5/5e/Visa_Inc._logo.svg/2560px-Visa_Inc._logo.svg.png',
                height: 60,
                errorBuilder: (context, error, stackTrace) => const Icon(Icons.credit_card, size: 60, color: Colors.blue),
              ),
            ),
            const SizedBox(height: 40),

            
            const Text(
              "SHIPPING DETAILS",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF005DA0)),
            ),
            const Divider(height: 20, thickness: 1),
            const SizedBox(height: 10),

            _buildInputLabel("MOBILE NUMBER"),
            _buildTextField("e.g. +9434567890", _mobileController, keyboardType: TextInputType.phone),
            const SizedBox(height: 25),

            _buildInputLabel("SHIPPING ADDRESS"),
            _buildTextField("Street name, Building, Apartment No.", _addressController),
            const SizedBox(height: 25),

            _buildInputLabel("ZIP CODE"),
            _buildTextField("e.g. 10001", _zipCodeController, keyboardType: TextInputType.number),
            const SizedBox(height: 35),

            
            const Text(
              "CARD DETAILS",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF005DA0)),
            ),
            const Divider(height: 20, thickness: 1),
            const SizedBox(height: 10),

            Row(
              children: [
                Expanded(
                  flex: 3,
                  child: _buildInputLabel("CARD NUMBER"),
                ),
                const SizedBox(width: 20),
                Expanded(
                  flex: 1,
                  child: _buildInputLabel("CVC"),
                ),
              ],
            ),
            Row(
              children: [
                Expanded(
                  flex: 3,
                  child: _buildTextField("**** **** **** ****", _cardNumberController, keyboardType: TextInputType.number),
                ),
                const SizedBox(width: 20),
                Expanded(
                  flex: 1,
                  child: _buildTextField("***", _cvcController, keyboardType: TextInputType.number, obscureText: true),
                ),
              ],
            ),
            const SizedBox(height: 25),

            _buildInputLabel("CARD HOLDER NAME"),
            _buildTextField("*************", _cardHolderController),
            const SizedBox(height: 25),

            _buildInputLabel("EXPIRATION DATE"),
            Row(
              children: [
                Expanded(
                  child: _buildDropdown(selectedDay, ["20", "21", "22"], (val) {
                    setState(() => selectedDay = val!);
                  }),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildDropdown(selectedMonth, ["February", "March", "April"], (val) {
                    setState(() => selectedMonth = val!);
                  }),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildDropdown(selectedYear, ["2018", "2019", "2020"], (val) {
                    setState(() => selectedYear = val!);
                  }),
                ),
              ],
            ),
            const SizedBox(height: 60),

            
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: _isLoading ? null : _submitOrder,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF005DA0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: _isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text(
                        "COMPLETE ORDER (TOTAL \$200)",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInputLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _buildTextField(
    String hint, 
    TextEditingController controller, {
    TextInputType keyboardType = TextInputType.text,
    bool obscureText = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF1F1F1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
        obscureText: obscureText,
        style: const TextStyle(color: Colors.black87),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.grey),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        ),
      ),
    );
  }

  Widget _buildDropdown(String value, List<String> items, ValueChanged<String?> onChanged) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFF1F1F1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          icon: const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
          items: items.map((String item) {
            return DropdownMenuItem(
              value: item,
              child: Text(item, style: const TextStyle(fontSize: 14, color: Colors.black87)),
            );
          }).toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }
}