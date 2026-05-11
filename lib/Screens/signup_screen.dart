import 'package:flutter/material.dart';
import 'login_screen.dart';


class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
  
    final Color backgroundColor = const Color(0xFFFFF9F6); 
    final Color fieldColor = Colors.grey.shade300;
    final Color orangeButtonColor = const Color(0xFFFFAE5D);

    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 40.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 30),
              
              
              Center(
                child: SizedBox(
                  height: 160,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Image.asset(
                'logo.png',
                height: 300.0,
          
                      ),
                      
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 20),
              
          
              const Text(
                'Sign Up',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              
              const SizedBox(height: 25),

              
              _buildTextField(hintText: 'Name', fillColor: fieldColor),
              const SizedBox(height: 15),
              _buildTextField(hintText: 'Email', fillColor: fieldColor),
              const SizedBox(height: 15),
              _buildTextField(hintText: 'Password', fillColor: fieldColor, isPassword: true),
              const SizedBox(height: 15),
              _buildTextField(hintText: 'Confirm Password', fillColor: fieldColor, isPassword: true),
              
              const SizedBox(height: 25),

            
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: orangeButtonColor,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30), 
                    ),
                  ),
                  child: const Text(
                    'Create Account',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 15),

          
              Row(
                children: [
                  const Expanded(child: Divider(color: Colors.black54, thickness: 1)),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Text(
                      'or continue with',
                      style: TextStyle(color: Colors.black87, fontSize: 14),
                    ),
                  ),
                  const Expanded(child: Divider(color: Colors.black54, thickness: 1)),
                ],
              ),

              const SizedBox(height: 15),

              
              SizedBox(
                width: double.infinity,
                height: 45,
                child: ElevatedButton(
                  onPressed: () {
                    
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: fieldColor,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10), 
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.g_mobiledata, color: Colors.blue, size: 30),
                      const SizedBox(width: 5),
                      const Text(
                        'Sign in with Google',
                        style: TextStyle(color: Colors.black, fontSize: 14),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Already have an account ? ',
                    style: TextStyle(color: Colors.black),
                  ),
                  GestureDetector(
                    onTap: () { Navigator.push(
                      context,
                         MaterialPageRoute(builder: (context) => const LoginScreen()),
                         );
                    },
                    child: const Text(
                      'Login',
                      style: TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildTextField({
    required String hintText,
    required Color fillColor,
    bool isPassword = false,
  }) {
    return TextField(
      obscureText: isPassword,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(color: Colors.grey),
        filled: true,
        fillColor: fillColor,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}