import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  String _selectedVehicle = 'Select Vehicle Type';
  String? _selectedRouteCode;
  Set<String> _selectedTags = {};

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
            ...[ 'Jeepney', 'Ceres Bus', 'V-Hire'].map((option) =>
                ListTile(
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

  void _onRouteSelected(String code) {
    HapticFeedback.lightImpact();
    setState(() {
      _selectedRouteCode = _selectedRouteCode == code ? null : code;
    });
  }

  void _proceedToRoute() {
    if (_selectedRouteCode == null) return;
    final selected = _routes.firstWhere((r) => r.code == _selectedRouteCode);
    // Navigate to route detail page
    // Navigator.pushNamed(context, '/route-detail', arguments: selected);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Navigating to ${selected.title}'),
        backgroundColor: const Color(0xFF1E5CB3),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.all(16),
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
                    ..._routes.map((route) {
                      final isSelected = _selectedRouteCode == route.code;
                      return _RouteCard(
                        route: route,
                        isSelected: isSelected,
                        selectedTags: _selectedTags,
                        onTap: () => _onRouteSelected(route.code),
                        onTagTap: (tag) {
                          setState(() {
                            if (_selectedTags.contains(tag)) {
                              _selectedTags.remove(tag);
                            } else {
                              _selectedTags.add(tag);
                            }
                          });
                        },
                      );
                    }).toList(),

                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ),

            _buildBottomNavBar(context),
          ],
        ),
      ),

      // Proceed FAB
      floatingActionButton: AnimatedSlide(
        duration: const Duration(milliseconds: 300),
        offset: _selectedRouteCode != null
            ? Offset.zero
            : const Offset(0, 2),
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 300),
          opacity: _selectedRouteCode != null ? 1.0 : 0.0,
          child: FloatingActionButton.extended(
            onPressed: _selectedRouteCode != null ? _proceedToRoute : null,
            backgroundColor: const Color(0xFF1E5CB3),
            foregroundColor: Colors.white,
            elevation: 4,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
            icon: const Icon(Icons.navigation_rounded),
            label: const Text(
              'Go to Route',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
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
              if (index == 0) return; // already on home
              if (index == 1) Navigator.pushReplacementNamed(context, '/search');
              if (index == 2) Navigator.pushReplacementNamed(context, '/card');
              if (index == 3) Navigator.pushReplacementNamed(context, '/profile');
            },
            child: Icon(
              items[index].icon,
              size: 28,
              color: isActive ? const Color(0xFFB8860B) : Colors.black38,
            ),
          );
        }),
      ),
    );
  }
}

// ─── Reusable Route Card Widget ───────────────────────────────────────────────

class _RouteCard extends StatelessWidget {
  final _RouteData route;
  final bool isSelected;
  final Set<String> selectedTags;
  final VoidCallback onTap;
  final Function(String) onTagTap;

  const _RouteCard({
    required this.route,
    required this.isSelected,
    required this.selectedTags,
    required this.onTap,
    required this.onTagTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF1E5CB3).withOpacity(0.07)
              : const Color(0xFFFFFDE7),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF1E5CB3)
                : Colors.amber.shade300,
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: const Color(0xFF1E5CB3).withOpacity(0.15),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                // Route Code Badge
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFF1E5CB3)
                        : Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isSelected
                          ? const Color(0xFF1E5CB3)
                          : Colors.amber.shade300,
                    ),
                  ),
                  child: Text(
                    route.code,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: isSelected ? Colors.white : Colors.black87,
                    ),
                  ),
                ),

                const Spacer(),

                // Selected checkmark
                AnimatedOpacity(
                  duration: const Duration(milliseconds: 200),
                  opacity: isSelected ? 1.0 : 0.0,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Color(0xFF1E5CB3),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.check,
                      size: 14,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // Route Title
            Text(
              route.title,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: isSelected
                    ? const Color(0xFF1E5CB3)
                    : Colors.black87,
              ),
            ),

            const SizedBox(height: 4),

            // Stops
            Row(
              children: [
                Icon(
                  Icons.route_rounded,
                  size: 14,
                  color: Colors.black38,
                ),
                const SizedBox(width: 4),
                Text(
                  route.stops,
                  style: const TextStyle(
                      fontSize: 13, color: Colors.black54),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Tag Pills Row
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: route.tags.map((tag) {
                final isTagSelected = selectedTags.contains(tag);
                return Padding(
                  padding: const EdgeInsets.only(left: 6),
                  child: GestureDetector(
                    onTap: () => onTagTap(tag),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 5),
                      decoration: BoxDecoration(
                        color: isTagSelected
                            ? const Color(0xFFB8860B)
                            : const Color(0xFFFFE57F),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        tag,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: isTagSelected
                              ? Colors.white
                              : const Color(0xFFB8860B),
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Data Models ──────────────────────────────────────────────────────────────

class _RouteData {
  final String code;
  final String title;
  final String stops;
  final List<String> tags;

  const _RouteData({
    required this.code,
    required this.title,
    required this.stops,
    required this.tags,
  });
}

class _NavItem {
  final IconData icon;
  final String label;

  const _NavItem({required this.icon, required this.label});
}