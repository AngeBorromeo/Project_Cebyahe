/*import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // ignore: prefer_final_fields
  Set<String> _selectedTags = {};
  int _selectedIndex = 0;
  String _selectedVehicle = 'Choose Vehicle Type';

  final List<String> _vehicleOptions = [
  
    'Jeepney',
    'Ceres Bus',
    'V-Hire',
  ];

  final List<_RouteData> _routes = [
  _RouteData(
    code: '01B',
    title: 'SM City Cebu → Pier 1',
    stops: 'Ayala → Carbon → Downtown',
    tags: ['Student', 'PWD', 'Senior'],
  ),
  _RouteData(
    code: '03',
    title: 'Lahug → Ayala Center',
    stops: 'IT Park → Banilad',
    tags: ['Student', 'PWD', 'Senior'],
  ),
  _RouteData(
    code: '20A',
    title: 'Mandaue → Cebu City',
    stops: 'SM Seaside → Consolacion',
    tags: ['Student', 'PWD', 'Senior'],
  ),
];
  void _showVehicleDropdown(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => StatefulBuilder(
        builder: (context, setModalState) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Select Vehicle Type',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8),
            ..._vehicleOptions.map((option) => ListTile(
                  leading: Icon(
                    option == 'Jeepney'
                        ? Icons.directions_bus
                        : option == 'Ceres Bus'
                            ? Icons.directions_bus_filled
                            : option == 'V-Hire'
                                ? Icons.airport_shuttle
                                : Icons.commute,
                    color: _selectedVehicle == option
                        ? const Color(0xFFB8860B)
                        : Colors.black38,
                  ),
                  title: Text(
                    option,
                    style: TextStyle(
                      fontWeight: _selectedVehicle == option
                          ? FontWeight.bold
                          : FontWeight.normal,
                      color: _selectedVehicle == option
                          ? const Color(0xFFB8860B)
                          : Colors.black87,
                    ),
                  ),
                  trailing: _selectedVehicle == option
                      ? const Icon(Icons.check, color: Color(0xFFB8860B))
                      : null,
                  onTap: () {
                    setState(() => _selectedVehicle = option);
                    Navigator.pop(context);
                  },
                )),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),

                    // Header
                    const Text(
                      'CEBYAHE',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1E5CB3),
                        letterSpacing: 1,
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Vehicle Dropdown Button
                    GestureDetector(
                      onTap: () => _showVehicleDropdown(context),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 14),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFE57F),
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              _selectedVehicle,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFB8860B),
                                letterSpacing: 1.2,
                              ),
                            ),
                            const Icon(
                              Icons.keyboard_arrow_down_rounded,
                              color: Color(0xFFB8860B),
                              size: 28,
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Traffic Alert Banner
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 14),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.amber.shade200),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.warning_amber_rounded,
                              color: Colors.orange, size: 20),
                          SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'Heavy traffic near Carbon Market - expect delays!',
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.black87,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 24),

                    // Nearby Routes Label
                    const Text(
                      'NEARBY ROUTES',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                        letterSpacing: 1.2,
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Route Cards
                    ..._routes.map((route) => _buildRouteCard(route)),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),

            // Bottom Nav Bar
            _buildBottomNavBar(context),
          ],
        ),
      ),
    );
  }

  Widget _buildRouteCard(_RouteData route) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFDE7),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.amber.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Route Code Badge
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.amber.shade300),
            ),
            child: Text(
              route.code,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
          ),

          const SizedBox(height: 10),

          // Route Title
          Text(
            route.title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),

          const SizedBox(height: 4),

          // Stops
          Text(
            route.stops,
            style: const TextStyle(fontSize: 13, color: Colors.black54),
          ),

          const SizedBox(height: 12),

          // Tag Pills Row
Row(
  mainAxisAlignment: MainAxisAlignment.end,
  children: route.tags.map((tag) {
    final isSelected = _selectedTags.contains(tag);
    return Padding(
      padding: const EdgeInsets.only(left: 6),
      child: GestureDetector(
        onTap: () {
          setState(() {
            if (_selectedTags.contains(tag)) {
              _selectedTags.remove(tag);
            } else {
              _selectedTags.add(tag);
            }
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFFB8860B) : const Color(0xFFFFE57F),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            tag,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.bold,
              color: isSelected ? Colors.white : const Color(0xFFB8860B),
            ),
          ),
        ),
      ),
    );
  }).toList(),
),
        ],
      ),
    );
  }

  Widget _buildBottomNavBar(BuildContext context) {
    final items = [
      _NavItem(icon: Icons.home_rounded, label: 'Home'),
      _NavItem(icon: Icons.search_rounded, label: 'Search'),
      _NavItem(icon: Icons.credit_card_rounded, label: 'Card'),
      _NavItem(icon: Icons.person_rounded, label: 'Profile'),
    ];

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
          final isActive = _selectedIndex == index;
          return GestureDetector(
            onTap: () {
              if (index == 1) {
                Navigator.pushNamed(context, '/search');
              } else {
                setState(() => _selectedIndex = index);
              }
            },
            child: Icon(
              items[index].icon,
              size: 28,
              color: isActive
                  ? const Color(0xFFB8860B)
                  : Colors.black38,
            ),
          );
        }),
      ),
    );
  }
}

class _RouteData {
  final String code;
  final String title;
  final String stops;
  final List<String> tags;  // ← changed to List<String>

  const _RouteData({
    required this.code,
    required this.title,
    required this.stops,
    required this.tags,  // ← changed to tags
  });
} 

class _NavItem {
  final IconData icon;
  final String label;

  const _NavItem({required this.icon, required this.label});
}
*/