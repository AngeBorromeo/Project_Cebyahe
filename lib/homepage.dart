import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'route_data.dart';
import 'route_detail_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  String _selectedVehicle = 'VEHICLE';
  String? _selectedRouteCode;
  final Set<String> _selectedTags = {};
  Position? _currentPosition;
  bool _isLocating = false;
  bool _showTrafficAlert = false;
  final String _trafficMessage =
      'Heavy traffic near Carbon Market - expect delays!';

  // ── Dropdown state ─────────────────────────────────────────────────────────
  bool _isDropdownOpen = false;
  final LayerLink _dropdownLayerLink = LayerLink();
  OverlayEntry? _dropdownOverlay;

  final List<String> _vehicleOptions = [
    'VEHICLE',
    'Jeepney',
    'Ceres Bus',
    'V-Hire',
  ];

  List<CebuRoute> get _filteredRoutes {
    if (_selectedVehicle == 'VEHICLE') {
      return cebuRoutes.take(3).toList();
    }
    final typeMap = {
      'Jeepney': 'Jeepney',
      'Ceres Bus': 'Ceres Bus',
      'V-Hire': 'V-Hire',
    };
    return cebuRoutes
        .where((r) => r.vehicleType == typeMap[_selectedVehicle])
        .take(5)
        .toList();
  }

  /// Returns the minimum distance from [pos] to ANY stop on the route
  /// (not just the first stop). This gives accurate "nearby" sorting.
  double _minDistanceToRoute(Position pos, CebuRoute route) {
    double minDist = double.infinity;
    for (final stop in route.stops) {
      final d = Geolocator.distanceBetween(
          pos.latitude, pos.longitude, stop.lat, stop.lng);
      if (d < minDist) minDist = d;
    }
    return minDist;
  }

  List<CebuRoute> get _nearbyRoutes {
    if (_currentPosition == null) return _filteredRoutes;
    final pos = _currentPosition!;
    // From ALL routes (not just filtered) find those with any stop within 1 km
    final pool = _selectedVehicle == 'VEHICLE'
        ? cebuRoutes
        : cebuRoutes.where((r) => r.vehicleType == _selectedVehicle);

    final nearby = pool
        .where((r) => _minDistanceToRoute(pos, r) <= 5000)
        .toList();
    nearby.sort((a, b) => _minDistanceToRoute(pos, a)
        .compareTo(_minDistanceToRoute(pos, b)));
    return nearby.isEmpty ? _filteredRoutes : nearby.take(5).toList();
  }

  double _distanceTo(
      double lat1, double lng1, double lat2, double lng2) {
    return Geolocator.distanceBetween(lat1, lng1, lat2, lng2);
  }

  Future<void> _getCurrentLocation() async {
    if (!mounted) return;
    setState(() => _isLocating = true);
    try {
      LocationPermission permission =
          await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.deniedForever) {
        if (mounted) setState(() => _isLocating = false);
        return;
      }
      final position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.medium);
      if (!mounted) return;
      setState(() {
        _currentPosition = position;
        _isLocating = false;
        final distToCarbon = _distanceTo(position.latitude,
            position.longitude, 10.2909, 123.8998);
        _showTrafficAlert = distToCarbon < 5000;
      });
    } catch (e) {
      if (mounted) setState(() => _isLocating = false);
    }
  }

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), _getCurrentLocation);
  }

  @override
  void dispose() {
    _closeDropdown();
    super.dispose();
  }

  // ── Inline dropdown (replaces bottom sheet) ────────────────────────────────

  void _toggleDropdown() {
    if (_isDropdownOpen) {
      _closeDropdown();
    } else {
      _openDropdown();
    }
  }

  void _openDropdown() {
    _dropdownOverlay = OverlayEntry(
      builder: (context) => GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: _closeDropdown,
        child: Stack(
          children: [
            CompositedTransformFollower(
              link: _dropdownLayerLink,
              showWhenUnlinked: false,
              offset: const Offset(0, 52),
              child: Material(
                color: Colors.transparent,
                child: Container(
                  width: MediaQuery.of(context).size.width - 40,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFE57F),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.amber.shade300),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withAlpha(25),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: _vehicleOptions.map((option) {
                      final isSelected = _selectedVehicle == option;
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedVehicle = option;
                            _selectedRouteCode = null;
                          });
                          _closeDropdown();
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 14),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? Colors.amber.shade200
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Row(
                            children: [
                              Text(
                                option,
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: isSelected
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                  color: isSelected
                                      ? const Color(0xFFB8860B)
                                      : Colors.black87,
                                  letterSpacing: 0.8,
                                ),
                              ),
                              const Spacer(),
                              if (isSelected)
                                const Icon(Icons.check_rounded,
                                    color: Color(0xFFB8860B), size: 18),
                            ],
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );

    Overlay.of(context).insert(_dropdownOverlay!);
    setState(() => _isDropdownOpen = true);
  }

  void _closeDropdown() {
    _dropdownOverlay?.remove();
    _dropdownOverlay = null;
    if (mounted) setState(() => _isDropdownOpen = false);
  }

  // ── Route selection ────────────────────────────────────────────────────────

  void _onRouteSelected(String code) {
    HapticFeedback.lightImpact();
    setState(() {
      _selectedRouteCode =
          _selectedRouteCode == code ? null : code;
    });
  }

  void _proceedToRoute() {
    if (_selectedRouteCode == null) return;
    final cebuRoute = cebuRoutes.firstWhere(
      (r) => r.code == _selectedRouteCode,
      orElse: () => cebuRoutes.first,
    );
    Navigator.push(
      context,
      MaterialPageRoute(
          builder: (_) => RouteDetailPage(route: cebuRoute)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final routes = _nearbyRoutes;

    return Scaffold(
      backgroundColor: const Color(0xFFFFFDE7),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),

                    Row(
                      children: [
                        const Text('CEBYAHE',
                            style: TextStyle(
                                fontSize: 32,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1E5CB3),
                                letterSpacing: 1)),
                        const Spacer(),
                        GestureDetector(
                          onTap: _getCurrentLocation,
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: _currentPosition != null
                                  ? const Color(0xFF1E5CB3)
                                      .withAlpha(25)
                                  : Colors.white,
                              shape: BoxShape.circle,
                              border: Border.all(
                                  color: Colors.amber.shade200),
                            ),
                            child: _isLocating
                                ? const SizedBox(
                                    width: 18,
                                    height: 18,
                                    child:
                                        CircularProgressIndicator(
                                            strokeWidth: 2,
                                            color: Color(
                                                0xFF1E5CB3)))
                                : Icon(
                                    _currentPosition != null
                                        ? Icons.my_location
                                        : Icons
                                            .location_searching,
                                    size: 18,
                                    color: _currentPosition != null
                                        ? const Color(0xFF1E5CB3)
                                        : Colors.black38),
                          ),
                        ),
                      ],
                    ),

                    if (_currentPosition != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          'Showing nearby routes',
                          style: TextStyle(
                              fontSize: 11,
                              color: const Color(0xFF1E5CB3)
                                  .withAlpha(178)),
                        ),
                      ),

                    const SizedBox(height: 16),

                    // Vehicle Dropdown Button
                    CompositedTransformTarget(
                      link: _dropdownLayerLink,
                      child: GestureDetector(
                        onTap: _toggleDropdown,
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 14),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFE57F),
                            borderRadius:
                                BorderRadius.circular(30),
                          ),
                          child: Row(
                            mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                            children: [
                              Text(_selectedVehicle,
                                  style: const TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFFB8860B),
                                      letterSpacing: 1.2)),
                              AnimatedRotation(
                                turns: _isDropdownOpen ? 0.5 : 0.0,
                                duration: const Duration(
                                    milliseconds: 200),
                                child: const Icon(
                                    Icons
                                        .keyboard_arrow_down_rounded,
                                    color: Color(0xFFB8860B),
                                    size: 28),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Traffic Alert
                    if (_showTrafficAlert)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 14),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius:
                              BorderRadius.circular(12),
                          border: Border.all(
                              color: Colors.amber.shade200),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                                Icons.warning_amber_rounded,
                                color: Colors.orange,
                                size: 20),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(_trafficMessage,
                                  style: const TextStyle(
                                      fontSize: 13,
                                      color: Colors.black87)),
                            ),
                            GestureDetector(
                              onTap: () => setState(() =>
                                  _showTrafficAlert = false),
                              child: const Icon(Icons.close,
                                  size: 16,
                                  color: Colors.black38),
                            ),
                          ],
                        ),
                      ),

                    if (_showTrafficAlert)
                      const SizedBox(height: 20),

                    // Routes Label
                    Row(
                      children: [
                        Text(
                          _currentPosition != null
                              ? 'NEARBY ROUTES'
                              : 'ROUTES',
                          style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                              letterSpacing: 1.2),
                        ),
                        if (_selectedVehicle != 'VEHICLE')
                          Padding(
                            padding:
                                const EdgeInsets.only(left: 8),
                            child: Container(
                              padding:
                                  const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 2),
                              decoration: BoxDecoration(
                                color:
                                    const Color(0xFFFFE57F),
                                borderRadius:
                                    BorderRadius.circular(10),
                              ),
                              child: Text(_selectedVehicle,
                                  style: const TextStyle(
                                      fontSize: 10,
                                      fontWeight:
                                          FontWeight.bold,
                                      color:
                                          Color(0xFFB8860B))),
                            ),
                          ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    // Route Cards
                    ...routes.map((route) {
                      final isSelected =
                          _selectedRouteCode == route.code;
                      return _RouteCard(
                        route: route,
                        isSelected: isSelected,
                        selectedTags: _selectedTags,
                        onTap: () =>
                            _onRouteSelected(route.code),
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
                    }),

                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ),

            _buildBottomNavBar(context),
          ],
        ),
      ),

      floatingActionButton: AnimatedSlide(
        duration: const Duration(milliseconds: 300),
        offset: _selectedRouteCode != null
            ? Offset.zero
            : const Offset(0, 2),
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 300),
          opacity: _selectedRouteCode != null ? 1.0 : 0.0,
          child: FloatingActionButton.extended(
            onPressed:
                _selectedRouteCode != null ? _proceedToRoute : null,
            backgroundColor: const Color(0xFF1E5CB3),
            foregroundColor: Colors.white,
            elevation: 4,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30)),
            icon: const Icon(Icons.navigation_rounded),
            label: const Text('Go to Route',
                style: TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 15)),
          ),
        ),
      ),
      floatingActionButtonLocation:
          FloatingActionButtonLocation.centerFloat,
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
            top: BorderSide(
                color: Colors.amber.shade200, width: 1)),
      ),
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (index) {
          final isActive = _selectedIndex == index;
          return GestureDetector(
            onTap: () {
              if (index == 0) return;
              if (index == 1)
                Navigator.pushReplacementNamed(
                    context, '/search');
              if (index == 2)
                Navigator.pushReplacementNamed(
                    context, '/schedule');
              if (index == 3)
                Navigator.pushReplacementNamed(
                    context, '/profile');
            },
            child: Icon(items[index].icon,
                size: 28,
                color: isActive
                    ? const Color(0xFFB8860B)
                    : Colors.black38),
          );
        }),
      ),
    );
  }
}

// ── Route Card ────────────────────────────────────────────────────────────────

class _RouteCard extends StatelessWidget {
  final CebuRoute route;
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

  Color get _vehicleColor {
    switch (route.vehicleType) {
      case 'Ceres Bus':
        return const Color(0xFF1E5CB3);
      case 'V-Hire':
        return Colors.green.shade700;
      default:
        return const Color(0xFFB8860B);
    }
  }

  bool get _isJeepney =>
      route.vehicleType == 'Jeepney' ||
      route.vehicleType == 'Modern Jeepney';

  /// Traditional jeepney: ₱13 base, ₱1.60/km after 4 km
  double get _traditionalFare {
    double fare = 13.00;
    if (route.distanceKm > 4) {
      fare += (route.distanceKm - 4) * 1.60;
    }
    return fare;
  }

  /// Modern jeepney: ₱14 base, ₱1.80/km after 4 km
  double get _modernFare {
    double fare = 14.00;
    if (route.distanceKm > 4) {
      fare += (route.distanceKm - 4) * 1.80;
    }
    return fare;
  }

  double _computeFare(CebuRoute route) {
    double ratePerKm = route.vehicleType == 'Ceres Bus'
        ? 2.20
        : route.vehicleType == 'V-Hire'
            ? 1.50
            : 1.80;
    double fare = route.baseFare;
    if (route.distanceKm > 4) {
      fare += (route.distanceKm - 4) * ratePerKm;
    }
    return fare;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF1E5CB3).withAlpha(18)
              : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF1E5CB3)
                : Colors.amber.shade200,
            width: isSelected ? 2 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(10),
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
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFF1E5CB3)
                        : Colors.amber.shade50,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isSelected
                          ? const Color(0xFF1E5CB3)
                          : Colors.amber.shade300,
                    ),
                  ),
                  child: Text(route.code,
                      style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: isSelected
                              ? Colors.white
                              : Colors.black87)),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: _vehicleColor.withAlpha(25),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(route.vehicleType,
                      style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: _vehicleColor)),
                ),
                const Spacer(),
                if (isSelected)
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                        color: Color(0xFF1E5CB3),
                        shape: BoxShape.circle),
                    child: const Icon(Icons.check,
                        size: 14, color: Colors.white),
                  ),
              ],
            ),

            const SizedBox(height: 10),

            Text(route.title,
                style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: isSelected
                        ? const Color(0xFF1E5CB3)
                        : Colors.black87)),

            const SizedBox(height: 10),

            _buildStopDots(route.stops),

            const SizedBox(height: 12),

            // ── Dual fare for jeepney, single for others ──────────────
            if (_isJeepney)
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF9C4),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.amber.shade200),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.payments_outlined,
                        size: 16, color: Color(0xFFB8860B)),
                    const SizedBox(width: 8),
                    // Traditional
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Traditional',
                            style: TextStyle(
                                fontSize: 9, color: Colors.black38)),
                        Text(
                            '₱${_traditionalFare.toStringAsFixed(0)}',
                            style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFB8860B))),
                      ],
                    ),
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 8),
                      width: 1,
                      height: 28,
                      color: Colors.amber.shade200,
                    ),
                    // Modern
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Modern',
                            style: TextStyle(
                                fontSize: 9, color: Colors.black38)),
                        Text(
                            '₱${_modernFare.toStringAsFixed(0)}',
                            style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1E5CB3))),
                      ],
                    ),
                    const SizedBox(width: 4),
                    const Text('est. fare',
                        style: TextStyle(
                            fontSize: 9, color: Colors.black38)),
                  ],
                ),
              )
            else
              Container(
                padding: const EdgeInsets.symmetric(
                    horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF9C4),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.amber.shade200),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.payments_outlined,
                        size: 16, color: Color(0xFFB8860B)),
                    const SizedBox(width: 8),
                    Text(
                        '₱${_computeFare(route).toStringAsFixed(2)}',
                        style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFB8860B))),
                    const SizedBox(width: 4),
                    const Text('estimated fare',
                        style: TextStyle(
                            fontSize: 10,
                            color: Colors.black38)),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildStopDots(List<RouteStop> stops) {
    return Row(
      children: List.generate(stops.length, (i) {
        final isFirst = i == 0;
        final isLast = i == stops.length - 1;
        return Expanded(
          child: Column(
            children: [
              Row(
                children: [
                  if (i > 0)
                    Expanded(
                        child: Container(
                            height: 1,
                            color: Colors.amber.shade300)),
                  Container(
                    width: isFirst || isLast ? 10 : 7,
                    height: isFirst || isLast ? 10 : 7,
                    decoration: BoxDecoration(
                      color: isFirst
                          ? const Color(0xFF1E5CB3)
                          : isLast
                              ? const Color(0xFFB8860B)
                              : Colors.amber.shade300,
                      shape: BoxShape.circle,
                    ),
                  ),
                  if (i < stops.length - 1)
                    Expanded(
                        child: Container(
                            height: 1,
                            color: Colors.amber.shade300)),
                ],
              ),
              const SizedBox(height: 4),
              if (isFirst || isLast)
                Text(
                  stops[i].name,
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                    color: isFirst
                        ? const Color(0xFF1E5CB3)
                        : const Color(0xFFB8860B),
                  ),
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                ),
            ],
          ),
        );
      }),
    );
  }
}

class _NavItem {
  final IconData icon;
  final String label;
  const _NavItem({required this.icon, required this.label});
}