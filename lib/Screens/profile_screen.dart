import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../Services/auth_services.dart';
import 'login_screen.dart';
import 'home_page.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({Key? key}) : super(key: key);

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String _name = "User Name";
  String _email = "Username@gmail.com";

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  
  void _loadUserData() {
    final user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      setState(() {
        _name = user.displayName ?? "No Name Provided";
        _email = user.email ?? "No Email Associated";
      });
    }
  }

  
  void _showEditNameDialog() {
    final TextEditingController nameController = TextEditingController(text: _name);
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Edit Profile Name"),
        content: TextField(
          controller: nameController,
          decoration: const InputDecoration(
            hintText: "Enter new profile name",
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () async {
              final newName = nameController.text.trim();
              if (newName.isNotEmpty) {
                try {
                  
                  await FirebaseAuth.instance.currentUser?.updateDisplayName(newName);
                  await FirebaseAuth.instance.currentUser?.reload();
                  _loadUserData(); 
                } catch (e) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("Failed to update profile: $e")),
                  );
                }
              }
              if (mounted) Navigator.pop(context);
            },
            child: const Text("Save", style: TextStyle(color: Colors.blue)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFFFDBB5A),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black, size: 30),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => ChanuFashionPage()),
            );
          },
        ),   
        title: const Text("Chanu Fashion", style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        centerTitle: false,
        actions: const [
          Icon(Icons.search, color: Colors.black, size: 28),
          SizedBox(width: 10),
          Icon(Icons.shopping_cart_outlined, color: Colors.black, size: 28),
          SizedBox(width: 10),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 30),
            const Text(
              "Profile",
              style: TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            const CircleAvatar(
              radius: 60,
              backgroundColor: Color(0xFFE0E0E0),
              child: Icon(Icons.person, size: 80, color: Colors.white),
            ),
            const SizedBox(height: 15),
            Text(
              _name,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(
              _email,
              style: const TextStyle(fontSize: 16, color: Colors.black, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 25),
            SizedBox(
              width: 220,
              height: 50,
              child: ElevatedButton(
                onPressed: _showEditNameDialog,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFDBB5A),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  "Edit profile",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),
            const Divider(height: 1, thickness: 1),
            ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
              leading: const Icon(Icons.settings, color: Colors.black, size: 35),
              title: const Text(
                "Setting",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              onTap: _showEditNameDialog,
            ),
            const Divider(height: 1, thickness: 1),
            ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 25, vertical: 10),
              leading: const Icon(Icons.logout, color: Colors.black, size: 35),
              title: const Text(
                "Log Out",
                style: TextStyle(
                  fontSize: 22, 
                  fontWeight: FontWeight.bold, 
                  color: Colors.red,
                ),
              ),
              onTap: () => _showLogoutDialog(context),
            ),
            const Divider(height: 1, thickness: 1),
          ],
        ),
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Log Out"),
        content: const Text("Are you sure logout?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () async {
              
              await AuthService().signOut();
              if (context.mounted) {
                
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                  (route) => false,
                );
              }
            },
            child: const Text("Log Out", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}