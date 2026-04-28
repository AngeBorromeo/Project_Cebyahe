import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  // Rider type selection state
  String? _selectedRider;

  final List<_RiderType> _riderTypes = [
    _RiderType(
      emoji: '🎓',
      label: 'Student',
      discount: '30% discount',
      tag: '',
    ),
    _RiderType(
      emoji: '🧑',
      label: 'Regular',
      discount: 'Standard Fare',
      tag: '',
    ),
    _RiderType(
      emoji: '♿',
      label: 'PWD',
      discount: '30% discount',
      tag: '✦ ...',
      isIcon: true,
    ),
    _RiderType(
      emoji: '👴',
      label: 'Senior',
      discount: '30% discount',
      tag: '',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF9C4),
      body: SafeArea(
        child: Column(
          children: [
            // Scrollable body
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Transport Image Row
                    _buildImageRow(),

                    const SizedBox(height: 20),

                    // Know your routes section
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const Text(
                            'Know your routes',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 8),
                          const Text(
                            'Find every PUJ, Ceres Bus & V-Hire\nroute in Cebu even offline.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.black54,
                              height: 1.5,
                            ),
                          ),
                          const SizedBox(height: 28),

                          // What type of rider
                          Align(
                            alignment: Alignment.centerLeft,
                            child: RichText(
                              text: const TextSpan(
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                                children: [
                                  TextSpan(text: 'What type of rider are you?'),
                            
                                ],
                              ),
                            ),
                          ),

                          const SizedBox(height: 16),

                          // Rider Type Grid
                          GridView.count(
                            crossAxisCount: 2,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                            childAspectRatio: 1.1,
                            children: _riderTypes.map((rider) {
                              final isSelected = _selectedRider == rider.label;
                              return _buildRiderCard(rider, isSelected);
                            }).toList(),
                          ),

                          const SizedBox(height: 24),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Bottom Navigation Bar
            _buildBottomNavBar(),
          ],
        ),
      ),
    );
  }

  Widget _buildImageRow() {
    // Placeholder colored containers mimicking transport photos
    final List<Color> colors = [
      Colors.blueGrey.shade200,
      Colors.amber.shade200,
      Colors.grey.shade300,
      Colors.blue.shade200,
    ];

    final List<IconData> icons = [
      Icons.directions_bus,
      Icons.directions_bus_filled,
      Icons.airport_shuttle,
      Icons.directions_boat,
    ];

    return SizedBox(
      height: 130,
      child: Row(
        children: List.generate(4, (index) {
          return Expanded(
            child: Container(
              margin: EdgeInsets.only(
                left: index == 0 ? 0 : 3,
                right: index == 3 ? 0 : 3,
              ),
              decoration: BoxDecoration(
                color: colors[index],
                borderRadius: BorderRadius.only(
                  bottomLeft: index == 0
                      ? const Radius.circular(16)
                      : Radius.zero,
                  bottomRight: index == 3
                      ? const Radius.circular(16)
                      : Radius.zero,
                ),
              ),
              child: Icon(
                icons[index],
                size: 40,
                color: Colors.white.withOpacity(0.8),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildRiderCard(_RiderType rider, bool isSelected) {
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedRider = rider.label;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? const Color(0xFFB8860B)
                : Colors.transparent,
            width: 2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Tag row
            Text(
              rider.tag,
              style: const TextStyle(
                fontSize: 11,
                color: Colors.black38,
              ),
            ),
            const Spacer(),
            // Emoji / Icon
            rider.isIcon
                ? const Icon(
                    Icons.accessible,
                    size: 36,
                    color: Colors.black87,
                  )
                : Text(
                    rider.emoji,
                    style: const TextStyle(fontSize: 36),
                  ),
            const SizedBox(height: 6),
            // Label
            Text(
              rider.label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 2),
            // Discount
            Text(
              rider.discount,
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFFB8860B),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNavBar() {
    final items = [
      _NavItem(icon: Icons.home_rounded, label: 'Home'),
      _NavItem(icon: Icons.search_rounded, label: 'Search'),
      _NavItem(icon: Icons.credit_card_rounded, label: 'Card'),
      _NavItem(icon: Icons.person_rounded, label: 'Profile'),
    ];

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFFF9C4),
        border: Border(
          top: BorderSide(color: Colors.amber.shade200, width: 1),
        ),
      ),
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (index) {
          final isActive = _selectedIndex == index;
          return GestureDetector(
            onTap: () => setState(() => _selectedIndex = index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              child: Icon(
                items[index].icon,
                size: 28,
                color: isActive
                    ? const Color(0xFFB8860B)
                    : Colors.black38,
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _RiderType {
  final String emoji;
  final String label;
  final String discount;
  final String tag;
  final bool isIcon;

  const _RiderType({
    required this.emoji,
    required this.label,
    required this.discount,
    required this.tag,
    this.isIcon = false,
  });
}

class _NavItem {
  final IconData icon;
  final String label;

  const _NavItem({required this.icon, required this.label});
}