import 'package:flutter/material.dart';

class PaymentPage extends StatefulWidget {
  const PaymentPage({Key? key}) : super(key: key);

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends State<PaymentPage> {
  
  String selectedDay = "20";
  String selectedMonth = "February";
  String selectedYear = "2018";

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
                  child: _buildTextField("**** **** ****"),
                ),
                const SizedBox(width: 20),
                Expanded(
                  flex: 1,
                  child: _buildTextField("***"),
                ),
              ],
            ),
            const SizedBox(height: 25),

            
            _buildInputLabel("CARD HOLDER NAME"),
            _buildTextField(" "),
            const SizedBox(height: 25),

            
            _buildInputLabel("EXPIRATION DATE"),
            Row(
              children: [
                Expanded(child: _buildDropdown(selectedDay, ["20", "21", "22"])),
                const SizedBox(width: 10),
                Expanded(child: _buildDropdown(selectedMonth, ["February", "March", "April"])),
                const SizedBox(width: 10),
                Expanded(child: _buildDropdown(selectedYear, ["2018", "2019", "2020"])),
              ],
            ),
            const SizedBox(height: 60),

            
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: () {
                
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF005DA0), // Dark blue
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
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

  
  Widget _buildTextField(String hint) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF1F1F1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.grey),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
        ),
      ),
    );
  }

  
  Widget _buildDropdown(String value, List<String> items) {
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
              child: Text(item, style: const TextStyle(fontSize: 14, color: Colors.grey)),
            );
          }).toList(),
          onChanged: (newValue) {
            setState(() {
              
            });
          },
        ),
      ),
    );
  }
}