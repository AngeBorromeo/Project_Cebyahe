import 'package:flutter/material.dart';

class StartPage extends StatelessWidget {
  const StartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF9C4), // pastel beige
      body: GestureDetector(
        onTap: () {
         Navigator.pushNamed(context, '/login');
        },
        child: SafeArea(
          child: Center(
          child: Column(
             mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 40),

              // Center Content
              Column(
                children: [
                  // Icon Container
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.brown.shade300),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.directions_bus,
                      size: 60,
                      color: Colors.brown,
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Title
                  const Text(
                    "CEBYAHE",
                    style: TextStyle(
                      fontSize: 50,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E5CB3), // blue
                      letterSpacing: 2,
                    ),
                  ),

                  const SizedBox(height: 10),

                  // Subtitle
                  const Text(
                    "Your Cebu transit companion",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.brown,
                    ),
                  ),

                  const SizedBox(height: 40),

              
                ],
              ),

              // Bottom Text
              Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: Text(
                  "Tap anywhere in the screen to get started!",
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.brown.withOpacity(0.7),
                
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      ),
    );
  }
}