import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFDE7),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(height: 28),

                    // Title
                    const Text(
                      'CEBYAHE',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1E5CB3),
                        letterSpacing: 2,
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Main Card
                    Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.amber.shade100),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.04),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // ABOUT THE APP
                          const Center(
                            child: Text(
                              'ABOUT THE APP',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFB8860B),
                                letterSpacing: 1.2,
                              ),
                            ),
                          ),

                          const SizedBox(height: 16),

                          RichText(
                            text: const TextSpan(
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.black87,
                                height: 1.7,
                              ),
                              children: [
                                TextSpan(
                                  text: 'CEBYAHE',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold),
                                ),
                                TextSpan(
                                  text:
                                      ' is a mobile application designed to guide commuters, students, and tourists in navigating Cebu\'s public transportation system. It provides accurate information on routes, fares, and drop-off points for PUJs, buses, and other transport options. The app helps users find the most efficient and affordable way to reach their destination by showing suggested routes, estimated travel time, and possible traffic conditions. With its offline access feature, CEBYAHE ensures convenience and making it a practical alternative to expensive ride-hailing services.',
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 28),

                          // OUR PURPOSE
                          const Center(
                            child: Text(
                              'OUR PURPOSE',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFB8860B),
                                letterSpacing: 1.2,
                              ),
                            ),
                          ),

                          const SizedBox(height: 16),

                          const Text(
                            'The purpose of our application is to show people who doesn\'t know their way around Cebu specifically and especially tourist/students who rely on "Moveit", "Maxim", or "Grab" which are ride-hailing services that are expensive compared to taking the public transportation. We want to provide a free, reliable, and easy-to-use guide that empowers every commuter to navigate Cebu\'s public transport system with confidence.',
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.black87,
                              height: 1.7,
                            ),
                          ),

                          const SizedBox(height: 16),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),

            _buildBottomNavBar(context),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNavBar(BuildContext context) {
    final items = [
      _NavItem(icon: Icons.home_rounded),
      _NavItem(icon: Icons.search_rounded),
      _NavItem(icon: Icons.credit_card_rounded),
      _NavItem(icon: Icons.person_rounded),
    ];

    final navRoutes = ['/home', '/search', '/schedule', '/profile'];

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFFFDE7),
        border: Border(
          top: BorderSide(color: Colors.amber.shade200, width: 1),
        ),
      ),
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (index) {
          return GestureDetector(
            onTap: () => Navigator.pushNamed(context, navRoutes[index]),
            child: Icon(
              items[index].icon,
              size: 28,
              color: Colors.black38,
            ),
          );
        }),
      ),
    );
  }
}

class _NavItem {
  final IconData icon;
  const _NavItem({required this.icon});
}