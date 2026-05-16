import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import 'dart:math' as math;
import 'route_data.dart';
import 'offline_page.dart';

class RouteDetailPage extends StatefulWidget {
  final CebuRoute route;
  const RouteDetailPage({super.key, required this.route});

  @override
  State<RouteDetailPage> createState() => _RouteDetailPageState();
}

class _RouteDetailPageState extends State<RouteDetailPage>
    with TickerProviderStateMixin {
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  bool _isFavorite = false;
  String _passengerType = 'Regular';

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 500));
    _fadeAnimation =
        CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut);
    _fadeController.forward();
    _loadPassengerType();
    _loadFavoriteState();
  }

  Future<void> _loadPassengerType() async {
    final prefs = await SharedPreferences.getInstance();
    if (mounted) {
      setState(() {
        _passengerType = prefs.getString('passenger_type') ?? 'Regular';
      });
    }
  }

  Future<void> _loadFavoriteState() async {
    final prefs = await SharedPreferences.getInstance();
    final savedIds = prefs.getStringList('favorite_route_ids') ?? [];
    if (mounted) {
      setState(() {
        _isFavorite = savedIds.contains(widget.route.code);
      });
    }
  }

  Future<void> _toggleFavorite() async {
    HapticFeedback.lightImpact();
    final newState = !_isFavorite;
    setState(() => _isFavorite = newState);

    final prefs = await SharedPreferences.getInstance();
    final savedIds = prefs.getStringList('favorite_route_ids') ?? [];

    if (newState) {
      // Add to favorites and save to offline routes
      if (!savedIds.contains(widget.route.code)) {
        savedIds.add(widget.route.code);
        await prefs.setStringList('favorite_route_ids', savedIds);
      }
      await _saveRouteOffline();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Row(
              children: [
                Icon(Icons.favorite, color: Colors.white, size: 16),
                SizedBox(width: 8),
                Text('Route saved to offline storage!'),
              ],
            ),
            backgroundColor: const Color(0xFF1E5CB3),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12)),
            margin: const EdgeInsets.all(16),
            duration: const Duration(seconds: 2),
          ),
        );
      }
    } else {
      // Remove from favorites
      savedIds.remove(widget.route.code);
      await prefs.setStringList('favorite_route_ids', savedIds);

      // Remove from offline routes
      final offlineRoutes = prefs.getStringList('offline_routes') ?? [];
      final updated =
          offlineRoutes.where((s) {
            try {
              final decoded = jsonDecode(s) as Map<String, dynamic>;
              return decoded['id'] != widget.route.code;
            } catch (_) {
              return true;
            }
          }).toList();
      await prefs.setStringList('offline_routes', updated);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text('Route removed from offline storage.'),
            backgroundColor: Colors.black54,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12)),
            margin: const EdgeInsets.all(16),
            duration: const Duration(seconds: 2),
          ),
        );
      }
    }
  }

  Future<void> _saveRouteOffline() async {
    final prefs = await SharedPreferences.getInstance();
    final offlineRoutes = prefs.getStringList('offline_routes') ?? [];

    // Check if already saved
    final alreadySaved = offlineRoutes.any((s) {
      try {
        final decoded = jsonDecode(s) as Map<String, dynamic>;
        return decoded['id'] == widget.route.code;
      } catch (_) {
        return false;
      }
    });

    if (alreadySaved) return;

    // Create SavedRoute from CebuRoute
    final savedRoute = SavedRoute(
      id: widget.route.code,
      name: '${widget.route.code} – ${widget.route.title}',
      from: widget.route.origin,
      to: widget.route.destination,
      sizeMb: (widget.route.distanceKm * 0.05).clamp(0.5, 2.0),
      vehicleType: widget.route.vehicleType,
      vehicleColor: widget.route.vehicleColor,
      downloadedAt: DateTime.now(),
    );

    offlineRoutes.add(jsonEncode(savedRoute.toJson()));
    await prefs.setStringList('offline_routes', offlineRoutes);
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  // ── Dual fare calculation ─────────────────────────────────────────────────

  /// Traditional Jeepney fare (baseFare ₱13, ₱1.60/km after 4km)
  double get _traditionalFare {
    double fare = 13.00;
    if (widget.route.vehicleType == 'Jeepney') {
      if (widget.route.distanceKm > 4) {
        fare += (widget.route.distanceKm - 4) * 1.60;
      }
    } else {
      fare = _computedFare; // fallback for non-jeepney
    }
    return _applyDiscount(fare);
  }

  /// Modern Jeepney fare (baseFare ₱14, ₱1.80/km after 4km)
  double get _modernFare {
    double fare = 14.00;
    if (widget.route.vehicleType == 'Jeepney' ||
        widget.route.vehicleType == 'Modern Jeepney') {
      if (widget.route.distanceKm > 4) {
        fare += (widget.route.distanceKm - 4) * 1.80;
      }
    } else {
      fare = _computedFare; // fallback for non-jeepney
    }
    return _applyDiscount(fare);
  }

  double get _computedFare {
    double ratePerKm = widget.route.vehicleType == 'Ceres Bus'
        ? 2.20
        : widget.route.vehicleType == 'V-Hire'
            ? 1.50
            : 1.80;
    double fare = widget.route.baseFare;
    if (widget.route.distanceKm > 4) {
      fare += (widget.route.distanceKm - 4) * ratePerKm;
    }
    return _applyDiscount(fare);
  }

  double _applyDiscount(double fare) {
    const discounts = {
      'Student': 0.20,
      'PWD': 0.20,
      'Senior Citizen': 0.20,
    };
    final discount = discounts[_passengerType] ?? 0.0;
    return fare * (1.0 - discount);
  }

  bool get _isJeepney =>
      widget.route.vehicleType == 'Jeepney' ||
      widget.route.vehicleType == 'Modern Jeepney';

  void _showGoToRouteModal() {
    HapticFeedback.mediumImpact();
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'dismiss',
      barrierColor: Colors.black54,
      transitionDuration: const Duration(milliseconds: 300),
      transitionBuilder: (ctx, anim, _, child) => SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 1),
          end: Offset.zero,
        ).animate(CurvedAnimation(parent: anim, curve: Curves.easeOutCubic)),
        child: child,
      ),
      pageBuilder: (ctx, _, __) => _GoToRouteModal(route: widget.route),
    );
  }

  @override
  Widget build(BuildContext context) {
    final route = widget.route;

    return Scaffold(
      backgroundColor: const Color(0xFFFFFDE7),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ── Header ─────────────────────────────────────────
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 16),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFF9C4),
                          border: Border(
                            bottom:
                                BorderSide(color: Colors.amber.shade200),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                GestureDetector(
                                  onTap: () => Navigator.pop(context),
                                  child: const Icon(Icons.arrow_back,
                                      color: Color(0xFFB8860B), size: 20),
                                ),
                                const Spacer(),
                                GestureDetector(
                                  onTap: _toggleFavorite,
                                  child: AnimatedSwitcher(
                                    duration:
                                        const Duration(milliseconds: 300),
                                    child: Icon(
                                      _isFavorite
                                          ? Icons.favorite
                                          : Icons.favorite_border,
                                      key: ValueKey(_isFavorite),
                                      color: _isFavorite
                                          ? Colors.red
                                          : Colors.black38,
                                      size: 22,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Text(
                              route.vehicleType.toUpperCase(),
                              style: const TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFB8860B),
                                letterSpacing: 1.5,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Expanded(
                                  child: Text(
                                    route.title,
                                    style: const TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black87,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    color:
                                        route.vehicleColor.withAlpha(25),
                                    borderRadius:
                                        BorderRadius.circular(20),
                                    border: Border.all(
                                        color: route.vehicleColor
                                            .withAlpha(102)),
                                  ),
                                  child: Text(
                                    route.code,
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                      color: route.vehicleColor,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      // ── Route Code Pills ───────────────────────────────
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 14),
                        child: SizedBox(
                          height: 36,
                          child: ListView.separated(
                            scrollDirection: Axis.horizontal,
                            itemCount: cebuRoutes.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(width: 8),
                            itemBuilder: (context, index) {
                              final r = cebuRoutes[index];
                              final isActive = r.code == route.code;
                              return GestureDetector(
                                onTap: () {
                                  if (!isActive) {
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) =>
                                            RouteDetailPage(route: r),
                                      ),
                                    );
                                  }
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 14, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: isActive
                                        ? const Color(0xFFB8860B)
                                        : Colors.white,
                                    borderRadius:
                                        BorderRadius.circular(20),
                                    border: Border.all(
                                      color: isActive
                                          ? const Color(0xFFB8860B)
                                          : Colors.amber.shade300,
                                    ),
                                  ),
                                  child: Text(
                                    r.code,
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                      color: isActive
                                          ? Colors.white
                                          : Colors.black54,
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),

                      Padding(
                        padding:
                            const EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // ── Stats Row ──────────────────────────────
                            Row(
                              children: [
                                _StatCard(
                                  icon: Icons.straighten,
                                  label: 'Distance',
                                  value:
                                      '${route.distanceKm.toStringAsFixed(1)} km',
                                ),
                                const SizedBox(width: 10),
                                _StatCard(
                                  icon: Icons.access_time,
                                  label: 'Duration',
                                  value: route.durationLabel,
                                ),
                                const SizedBox(width: 10),
                                // Fare stat shows combined or single
                                _StatCard(
                                  icon: Icons.payments_outlined,
                                  label: 'Fare',
                                  value: _isJeepney
                                      ? '₱${_traditionalFare.toStringAsFixed(0)}-${_modernFare.toStringAsFixed(0)}'
                                      : '₱${_computedFare.toStringAsFixed(2)}',
                                  valueColor: const Color(0xFFB8860B),
                                ),
                              ],
                            ),

                            const SizedBox(height: 16),

                            // ── Dual Fare Widget (Jeepney only) ────────
                            if (_isJeepney) _buildDualFareWidget(),

                            if (!_isJeepney) const SizedBox(height: 4),

                            const SizedBox(height: 16),

                            // ── Description ────────────────────────────
                            const Text(
                              'ABOUT THIS ROUTE',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: Colors.black45,
                                letterSpacing: 1.2,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              route.description,
                              style: const TextStyle(
                                fontSize: 13,
                                color: Colors.black54,
                                height: 1.6,
                              ),
                            ),

                            const SizedBox(height: 20),

                            // ── Stops Timeline ─────────────────────────
                            const Text(
                              'ROUTE STOPS',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: Colors.black45,
                                letterSpacing: 1.2,
                              ),
                            ),
                            const SizedBox(height: 12),
                            _buildStopsTimeline(route.stops),

                            const SizedBox(height: 20),

                            // ── Google Map Preview ─────────────────────
                            const Text(
                              'MAP PREVIEW',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: Colors.black45,
                                letterSpacing: 1.2,
                              ),
                            ),
                            const SizedBox(height: 10),
                            _GoogleMapPreview(route: route),

                            const SizedBox(height: 20),

                            // ── Tourist Highlights ─────────────────────
                            const Text(
                              'TOURIST HIGHLIGHTS',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                                color: Colors.black45,
                                letterSpacing: 1.2,
                              ),
                            ),
                            const SizedBox(height: 10),
                            ...route.touristHighlights.map(
                              (h) => Padding(
                                padding:
                                    const EdgeInsets.only(bottom: 8),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 28,
                                      height: 28,
                                      decoration: BoxDecoration(
                                        color:
                                            const Color(0xFFFFE57F),
                                        borderRadius:
                                            BorderRadius.circular(8),
                                      ),
                                      child: const Icon(
                                        Icons.place_outlined,
                                        size: 16,
                                        color: Color(0xFFB8860B),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Text(
                                        h,
                                        style: const TextStyle(
                                          fontSize: 13,
                                          color: Colors.black87,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            const SizedBox(height: 100),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // ── Bottom Bar ────────────────────────────────────────────
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFFDE7),
                  border: Border(
                    top: BorderSide(color: Colors.amber.shade200),
                  ),
                ),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _showGoToRouteModal,
                    icon: const Icon(Icons.navigation_rounded),
                    label: const Text(
                      'Go To Route',
                      style: TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1E5CB3),
                      foregroundColor: Colors.white,
                      padding:
                          const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30)),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ── Dual Fare Widget ──────────────────────────────────────────────────────
  Widget _buildDualFareWidget() {
    final hasDiscount = _passengerType != 'Regular';
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: hasDiscount ? Colors.green.shade50 : const Color(0xFFFFF9C4),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: hasDiscount ? Colors.green.shade200 : Colors.amber.shade300,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                hasDiscount ? Icons.discount_outlined : Icons.payments_outlined,
                size: 14,
                color: hasDiscount
                    ? Colors.green.shade700
                    : const Color(0xFFB8860B),
              ),
              const SizedBox(width: 6),
              Text(
                hasDiscount
                    ? 'ESTIMATED FARE (20% Discount Applied)'
                    : 'ESTIMATED FARE',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                  color: hasDiscount
                      ? Colors.green.shade700
                      : Colors.black45,
                  letterSpacing: 0.8,
                ),
              ),
              if (hasDiscount) ...[
                const Spacer(),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.green.shade100,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    '$_passengerType',
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.bold,
                      color: Colors.green.shade700,
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              // Traditional Jeepney Fare
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.amber.shade200),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Traditional',
                        style: TextStyle(
                            fontSize: 10,
                            color: Colors.black45,
                            fontWeight: FontWeight.w500),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '₱${_traditionalFare.toStringAsFixed(2)}',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: hasDiscount
                              ? Colors.green.shade700
                              : const Color(0xFFB8860B),
                        ),
                      ),
                      const Text(
                        'PUJ / Old Jeepney',
                        style: TextStyle(fontSize: 9, color: Colors.black38),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),
              // Modern Jeepney Fare
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: const Color(0xFF1E5CB3).withAlpha(80)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Modern',
                        style: TextStyle(
                            fontSize: 10,
                            color: Colors.black45,
                            fontWeight: FontWeight.w500),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '₱${_modernFare.toStringAsFixed(2)}',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: hasDiscount
                              ? Colors.green.shade700
                              : const Color(0xFF1E5CB3),
                        ),
                      ),
                      const Text(
                        'Modern Jeepney',
                        style: TextStyle(fontSize: 9, color: Colors.black38),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStopsTimeline(List<RouteStop> stops) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.amber.shade100),
      ),
      child: Column(
        children: List.generate(stops.length, (index) {
          final stop = stops[index];
          final isFirst = index == 0;
          final isLast = index == stops.length - 1;
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 24,
                child: Column(
                  children: [
                    if (!isFirst)
                      Container(
                          width: 2,
                          height: 8,
                          color: Colors.amber.shade300),
                    Container(
                      width: isFirst || isLast ? 14 : 10,
                      height: isFirst || isLast ? 14 : 10,
                      decoration: BoxDecoration(
                        color: isFirst
                            ? const Color(0xFF1E5CB3)
                            : isLast
                                ? const Color(0xFFB8860B)
                                : Colors.amber.shade300,
                        shape: BoxShape.circle,
                        border: (isFirst || isLast)
                            ? Border.all(color: Colors.white, width: 2)
                            : null,
                        boxShadow: (isFirst || isLast)
                            ? [
                                BoxShadow(
                                  color: (isFirst
                                          ? const Color(0xFF1E5CB3)
                                          : const Color(0xFFB8860B))
                                      .withAlpha(76),
                                  blurRadius: 4,
                                )
                              ]
                            : null,
                      ),
                    ),
                    if (!isLast)
                      Container(
                          width: 2,
                          height: 8,
                          color: Colors.amber.shade300),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        stop.name,
                        style: TextStyle(
                          fontSize: isFirst || isLast ? 14 : 13,
                          fontWeight: isFirst || isLast
                              ? FontWeight.bold
                              : FontWeight.normal,
                          color: isFirst
                              ? const Color(0xFF1E5CB3)
                              : isLast
                                  ? const Color(0xFFB8860B)
                                  : Colors.black54,
                        ),
                      ),
                      if (stop.description != null)
                        Text(
                          stop.description!,
                          style: const TextStyle(
                              fontSize: 11, color: Colors.black38),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }
}

// ── Google Map Preview — lazy load ────────────────────────────────────────────

class _GoogleMapPreview extends StatefulWidget {
  final CebuRoute route;
  const _GoogleMapPreview({required this.route});

  @override
  State<_GoogleMapPreview> createState() => _GoogleMapPreviewState();
}

class _GoogleMapPreviewState extends State<_GoogleMapPreview> {
  GoogleMapController? _mapController;
  final Set<Marker> _markers = {};
  final Set<Polyline> _polylines = {};
  bool _mapLoaded = false;

  void _buildMarkersAndPolylines() {
    final stops = widget.route.stops;
    for (int i = 0; i < stops.length; i++) {
      final stop = stops[i];
      final isFirst = i == 0;
      final isLast = i == stops.length - 1;
      _markers.add(
        Marker(
          markerId: MarkerId('stop_$i'),
          position: LatLng(stop.lat, stop.lng),
          infoWindow: InfoWindow(
            title: stop.name,
            snippet: isFirst
                ? '🟢 Origin'
                : isLast
                    ? '🔴 Destination'
                    : '📍 Stop ${i + 1}',
          ),
          icon: isFirst
              ? BitmapDescriptor.defaultMarkerWithHue(
                  BitmapDescriptor.hueBlue)
              : isLast
                  ? BitmapDescriptor.defaultMarkerWithHue(
                      BitmapDescriptor.hueOrange)
                  : BitmapDescriptor.defaultMarkerWithHue(
                      BitmapDescriptor.hueYellow),
        ),
      );
    }
    _polylines.add(
      Polyline(
        polylineId: const PolylineId('route'),
        points: stops.map((s) => LatLng(s.lat, s.lng)).toList(),
        color: const Color(0xFF1E5CB3),
        width: 4,
        patterns: [],
      ),
    );
  }

  LatLng get _centerPoint {
    final stops = widget.route.stops;
    if (stops.isEmpty) return const LatLng(10.3157, 123.8854);
    final avgLat =
        stops.map((s) => s.lat).reduce((a, b) => a + b) / stops.length;
    final avgLng =
        stops.map((s) => s.lng).reduce((a, b) => a + b) / stops.length;
    return LatLng(avgLat, avgLng);
  }

  double get _zoomLevel {
    final stops = widget.route.stops;
    if (stops.length < 2) return 14;
    final lats = stops.map((s) => s.lat).toList();
    final lngs = stops.map((s) => s.lng).toList();
    final latDiff = lats.reduce(math.max) - lats.reduce(math.min);
    final lngDiff = lngs.reduce(math.max) - lngs.reduce(math.min);
    final maxDiff = math.max(latDiff, lngDiff);
    if (maxDiff > 1.0) return 9;
    if (maxDiff > 0.5) return 10;
    if (maxDiff > 0.2) return 11;
    if (maxDiff > 0.1) return 12;
    if (maxDiff > 0.05) return 13;
    return 14;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (!_mapLoaded) {
          _buildMarkersAndPolylines();
          setState(() => _mapLoaded = true);
          return;
        }
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => NavigationScreen(route: widget.route),
          ),
        );
      },
      child: Container(
        height: 220,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.amber.shade200),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(20),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: _mapLoaded
              ? Stack(
                  children: [
                    GoogleMap(
                      initialCameraPosition: CameraPosition(
                        target: _centerPoint,
                        zoom: _zoomLevel,
                      ),
                      markers: _markers,
                      polylines: _polylines,
                      onMapCreated: (controller) =>
                          _mapController = controller,
                      myLocationButtonEnabled: false,
                      zoomControlsEnabled: false,
                      scrollGesturesEnabled: false,
                      zoomGesturesEnabled: false,
                      rotateGesturesEnabled: false,
                      tiltGesturesEnabled: false,
                      mapType: MapType.normal,
                    ),
                    Positioned(
                      bottom: 12,
                      right: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1E5CB3),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF1E5CB3).withAlpha(102),
                              blurRadius: 8,
                            ),
                          ],
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.navigation_rounded,
                                size: 14, color: Colors.white),
                            SizedBox(width: 6),
                            Text(
                              'Start Navigation',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                )
              : Container(
                  color: const Color(0xFFF0F4FF),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1E5CB3).withAlpha(20),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.map_outlined,
                            size: 36, color: Color(0xFF1E5CB3)),
                      ),
                      const SizedBox(height: 10),
                      const Text(
                        'Tap to load map',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1E5CB3),
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Saves memory on your device',
                        style:
                            TextStyle(fontSize: 11, color: Colors.black38),
                      ),
                    ],
                  ),
                ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _mapController?.dispose();
    super.dispose();
  }
}

// ── Stat Card ─────────────────────────────────────────────────────────────────

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color? valueColor;

  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.amber.shade100),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, size: 16, color: Colors.black38),
            const SizedBox(height: 6),
            Text(
              value,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: valueColor ?? Colors.black87,
              ),
            ),
            Text(
              label,
              style: const TextStyle(fontSize: 10, color: Colors.black38),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Go To Route Modal ─────────────────────────────────────────────────────────

class _GoToRouteModal extends StatelessWidget {
  final CebuRoute route;
  const _GoToRouteModal({required this.route});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomCenter,
      child: Material(
        color: Colors.transparent,
        child: Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: const Color(0xFFFFFDE7),
            borderRadius: BorderRadius.circular(28),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(38),
                blurRadius: 20,
                offset: const Offset(0, -4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.amber.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Go To Route',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E5CB3),
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.amber.shade200),
                ),
                child: Column(
                  children: [
                    Container(
                      height: 130,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF0F4FF),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.route,
                                size: 32,
                                color: const Color(0xFF1E5CB3).withAlpha(120)),
                            const SizedBox(height: 6),
                            Text(
                              '${route.stops.first.name} → ${route.stops.last.name}',
                              style: const TextStyle(
                                  fontSize: 12,
                                  color: Colors.black54,
                                  fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              '${route.stops.length} stops • ${route.distanceKm} km',
                              style: const TextStyle(
                                  fontSize: 11, color: Colors.black38),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: route.vehicleColor.withAlpha(25),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            route.code,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: route.vehicleColor,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            route.title,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        _ModalStat(Icons.access_time, route.durationLabel),
                        const SizedBox(width: 16),
                        _ModalStat(Icons.straighten,
                            '${route.distanceKm.toStringAsFixed(1)} km'),
                        const SizedBox(width: 16),
                        _ModalStat(Icons.directions_bus, route.vehicleType),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        side: BorderSide(color: Colors.amber.shade300),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30)),
                      ),
                      child: const Text(
                        'Cancel',
                        style: TextStyle(
                          color: Colors.black54,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => NavigationScreen(route: route),
                          ),
                        );
                      },
                      icon: const Icon(Icons.navigation_rounded, size: 18),
                      label: const Text(
                        'Start Navigation',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1E5CB3),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30)),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ModalStat extends StatelessWidget {
  final IconData icon;
  final String label;
  const _ModalStat(this.icon, this.label);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 14, color: Colors.black38),
        const SizedBox(width: 4),
        Text(label,
            style: const TextStyle(fontSize: 12, color: Colors.black54)),
      ],
    );
  }
}

// ── Navigation Screen ─────────────────────────────────────────────────────────

class NavigationScreen extends StatefulWidget {
  final CebuRoute route;
  const NavigationScreen({super.key, required this.route});

  @override
  State<NavigationScreen> createState() => _NavigationScreenState();
}

class _NavigationScreenState extends State<NavigationScreen> {
  GoogleMapController? _mapController;
  bool _isNavigating = false;
  int _currentStopIndex = 0;
  final Set<Marker> _markers = {};
  final Set<Polyline> _polylines = {};
  final Set<Circle> _circles = {};

  @override
  void initState() {
    super.initState();
    _buildMap();
  }

  void _buildMap() {
    _markers.clear();
    _polylines.clear();
    _circles.clear();

    final stops = widget.route.stops;

    for (int i = 0; i < stops.length; i++) {
      final isFirst = i == 0;
      final isLast = i == stops.length - 1;
      final isCurrent = i == _currentStopIndex && _isNavigating;
      final isPassed = i < _currentStopIndex && _isNavigating;

      _markers.add(
        Marker(
          markerId: MarkerId('nav_stop_$i'),
          position: LatLng(stops[i].lat, stops[i].lng),
          infoWindow: InfoWindow(
            title: stops[i].name,
            snippet: isFirst
                ? 'Origin'
                : isLast
                    ? 'Destination'
                    : 'Stop ${i + 1} of ${stops.length}',
          ),
          icon: isCurrent
              ? BitmapDescriptor.defaultMarkerWithHue(
                  BitmapDescriptor.hueGreen)
              : isPassed
                  ? BitmapDescriptor.defaultMarkerWithHue(
                      BitmapDescriptor.hueViolet)
                  : isFirst
                      ? BitmapDescriptor.defaultMarkerWithHue(
                          BitmapDescriptor.hueBlue)
                      : isLast
                          ? BitmapDescriptor.defaultMarkerWithHue(
                              BitmapDescriptor.hueOrange)
                          : BitmapDescriptor.defaultMarkerWithHue(
                              BitmapDescriptor.hueYellow),
          zIndex: isCurrent ? 2 : 1,
        ),
      );
    }

    if (_currentStopIndex > 0 && _isNavigating) {
      _polylines.add(
        Polyline(
          polylineId: const PolylineId('completed'),
          points: stops
              .sublist(0, _currentStopIndex + 1)
              .map((s) => LatLng(s.lat, s.lng))
              .toList(),
          color: Colors.green,
          width: 6,
        ),
      );
    }

    _polylines.add(
      Polyline(
        polylineId: const PolylineId('remaining'),
        points: stops
            .sublist(_isNavigating ? _currentStopIndex : 0)
            .map((s) => LatLng(s.lat, s.lng))
            .toList(),
        color: const Color(0xFF1E5CB3),
        width: 5,
        patterns: _isNavigating
            ? [PatternItem.dash(20), PatternItem.gap(10)]
            : [],
      ),
    );

    if (_isNavigating && _currentStopIndex < stops.length) {
      _circles.add(
        Circle(
          circleId: const CircleId('current_location'),
          center: LatLng(stops[_currentStopIndex].lat,
              stops[_currentStopIndex].lng),
          radius: 80,
          fillColor: const Color(0xFF1E5CB3).withAlpha(51),
          strokeColor: const Color(0xFF1E5CB3),
          strokeWidth: 2,
        ),
      );
    }
  }

  void _animateCameraToCurrentStop() {
    final stops = widget.route.stops;
    if (_mapController != null && _currentStopIndex < stops.length) {
      _mapController!.animateCamera(
        CameraUpdate.newCameraPosition(
          CameraPosition(
            target: LatLng(stops[_currentStopIndex].lat,
                stops[_currentStopIndex].lng),
            zoom: 15,
            tilt: _isNavigating ? 45 : 0,
          ),
        ),
      );
    }
  }

  void _recenterMap() {
    if (!_isNavigating) {
      final stops = widget.route.stops;
      if (stops.isEmpty || _mapController == null) return;
      final bounds = _boundsFromStops(stops);
      _mapController!
          .animateCamera(CameraUpdate.newLatLngBounds(bounds, 60));
    } else {
      _animateCameraToCurrentStop();
    }
  }

  LatLngBounds _boundsFromStops(List<RouteStop> stops) {
    double minLat = stops.first.lat;
    double maxLat = stops.first.lat;
    double minLng = stops.first.lng;
    double maxLng = stops.first.lng;
    for (final s in stops) {
      minLat = math.min(minLat, s.lat);
      maxLat = math.max(maxLat, s.lat);
      minLng = math.min(minLng, s.lng);
      maxLng = math.max(maxLng, s.lng);
    }
    return LatLngBounds(
      southwest: LatLng(minLat, minLng),
      northeast: LatLng(maxLat, maxLng),
    );
  }

  LatLng get _initialCenter {
    final stops = widget.route.stops;
    if (stops.isEmpty) return const LatLng(10.3157, 123.8854);
    return LatLng(
      stops.map((s) => s.lat).reduce((a, b) => a + b) / stops.length,
      stops.map((s) => s.lng).reduce((a, b) => a + b) / stops.length,
    );
  }

  double get _initialZoom {
    final stops = widget.route.stops;
    if (stops.length < 2) return 14;
    final latDiff = stops.map((s) => s.lat).reduce(math.max) -
        stops.map((s) => s.lat).reduce(math.min);
    final lngDiff = stops.map((s) => s.lng).reduce(math.max) -
        stops.map((s) => s.lng).reduce(math.min);
    final d = math.max(latDiff, lngDiff);
    if (d > 1.0) return 9;
    if (d > 0.5) return 10;
    if (d > 0.2) return 11;
    if (d > 0.1) return 12;
    return 13;
  }

  double get _progressPercent => widget.route.stops.isEmpty
      ? 0
      : _currentStopIndex / (widget.route.stops.length - 1);

  double get _remainingKm =>
      widget.route.distanceKm * (1 - _progressPercent);

  double get _remainingMinutes =>
      widget.route.estimatedMinutes * (1 - _progressPercent);

  @override
  void dispose() {
    _mapController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final route = widget.route;
    final stops = route.stops;
    final nextStop = _currentStopIndex < stops.length - 1
        ? stops[_currentStopIndex + 1]
        : null;

    return Scaffold(
      body: Stack(
        children: [
          // ── Google Map ───────────────────────────────────────────────
          GoogleMap(
            initialCameraPosition: CameraPosition(
              target: _initialCenter,
              zoom: _initialZoom,
            ),
            markers: _markers,
            polylines: _polylines,
            circles: _circles,
            onMapCreated: (controller) {
              _mapController = controller;
              Future.delayed(const Duration(milliseconds: 300), () {
                if (stops.length > 1) {
                  _mapController!.animateCamera(
                    CameraUpdate.newLatLngBounds(
                        _boundsFromStops(stops), 80),
                  );
                }
              });
            },
            myLocationEnabled: true,
            myLocationButtonEnabled: false,
            zoomControlsEnabled: false,
            mapToolbarEnabled: false,
            mapType: MapType.normal,
          ),

          // ── Top Bar ──────────────────────────────────────────────────
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 16, vertical: 12),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withAlpha(51),
                              blurRadius: 8,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.arrow_back,
                          color: Color(0xFF1E5CB3),
                          size: 20,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withAlpha(38),
                              blurRadius: 8,
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: route.vehicleColor.withAlpha(38),
                                borderRadius:
                                    BorderRadius.circular(10),
                              ),
                              child: Text(
                                route.code,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: route.vehicleColor,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                route.title,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // ── Next Stop Card ───────────────────────────────────────────
          if (_isNavigating && nextStop != null)
            Positioned(
              top: 110,
              left: 16,
              right: 16,
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E5CB3),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF1E5CB3).withAlpha(102),
                      blurRadius: 12,
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    const Icon(Icons.turn_slight_right,
                        color: Colors.white, size: 28),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Next Stop',
                            style:
                                TextStyle(color: Colors.white70, fontSize: 11),
                          ),
                          Text(
                            nextStop.name,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      '${(route.distanceKm / stops.length).toStringAsFixed(1)} km',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),

          // ── Bottom Panel ─────────────────────────────────────────────
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 30),
              decoration: BoxDecoration(
                color: const Color(0xFFFFFDE7),
                borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(24)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withAlpha(38),
                    blurRadius: 16,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 40,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.amber.shade300,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: 16),

                  Row(
                    children: [
                      Expanded(
                        child: _NavStat(
                          icon: Icons.access_time,
                          label: 'ETA',
                          value: _isNavigating
                              ? '${_remainingMinutes.toInt()} min'
                              : route.durationLabel,
                        ),
                      ),
                      Container(
                          width: 1,
                          height: 40,
                          color: Colors.amber.shade200),
                      Expanded(
                        child: _NavStat(
                          icon: Icons.straighten,
                          label: 'Remaining',
                          value: _isNavigating
                              ? '${_remainingKm.toStringAsFixed(1)} km'
                              : '${route.distanceKm} km',
                        ),
                      ),
                      Container(
                          width: 1,
                          height: 40,
                          color: Colors.amber.shade200),
                      Expanded(
                        child: _NavStat(
                          icon: Icons.place,
                          label: 'Stop',
                          value: _isNavigating
                              ? '${_currentStopIndex + 1}/${stops.length}'
                              : '${stops.length} stops',
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: _progressPercent,
                      backgroundColor: Colors.amber.shade100,
                      color: const Color(0xFF1E5CB3),
                      minHeight: 8,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        stops.isNotEmpty ? stops.first.name : '',
                        style: const TextStyle(
                            fontSize: 11, color: Colors.black38),
                      ),
                      Text(
                        stops.isNotEmpty ? stops.last.name : '',
                        style: const TextStyle(
                            fontSize: 11, color: Colors.black38),
                      ),
                    ],
                  ),

                  const SizedBox(height: 12),

                  if (_isNavigating)
                    SizedBox(
                      height: 32,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: stops.length,
                        separatorBuilder: (_, __) =>
                            const SizedBox(width: 6),
                        itemBuilder: (context, i) {
                          final passed = i < _currentStopIndex;
                          final current = i == _currentStopIndex;
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                _currentStopIndex = i;
                                _buildMap();
                              });
                              _animateCameraToCurrentStop();
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: current
                                    ? const Color(0xFF1E5CB3)
                                    : passed
                                        ? Colors.green.shade100
                                        : Colors.white,
                                borderRadius:
                                    BorderRadius.circular(16),
                                border: Border.all(
                                  color: current
                                      ? const Color(0xFF1E5CB3)
                                      : passed
                                          ? Colors.green.shade300
                                          : Colors.amber.shade200,
                                ),
                              ),
                              child: Text(
                                stops[i].name,
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: current
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                  color: current
                                      ? Colors.white
                                      : passed
                                          ? Colors.green.shade700
                                          : Colors.black54,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                  if (_isNavigating) const SizedBox(height: 12),

                  Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          border:
                              Border.all(color: Colors.amber.shade200),
                        ),
                        child: IconButton(
                          icon: const Icon(Icons.my_location,
                              color: Color(0xFF1E5CB3)),
                          onPressed: _recenterMap,
                        ),
                      ),
                      const SizedBox(width: 8),
                      if (_isNavigating)
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            border: Border.all(
                                color: Colors.amber.shade200),
                          ),
                          child: IconButton(
                            icon: const Icon(Icons.skip_previous,
                                color: Colors.black54),
                            onPressed: _currentStopIndex > 0
                                ? () {
                                    setState(() {
                                      _currentStopIndex--;
                                      _buildMap();
                                    });
                                    _animateCameraToCurrentStop();
                                  }
                                : null,
                          ),
                        ),
                      if (_isNavigating) const SizedBox(width: 8),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () {
                            HapticFeedback.mediumImpact();
                            setState(() {
                              _isNavigating = !_isNavigating;
                              if (!_isNavigating) {
                                _currentStopIndex = 0;
                              }
                              _buildMap();
                            });
                            if (_isNavigating) {
                              _animateCameraToCurrentStop();
                            } else {
                              _recenterMap();
                            }
                          },
                          icon: Icon(
                            _isNavigating
                                ? Icons.stop_circle_outlined
                                : Icons.play_arrow_rounded,
                          ),
                          label: Text(
                            _isNavigating
                                ? 'Stop Navigation'
                                : 'Start Navigation',
                            style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _isNavigating
                                ? Colors.red.shade400
                                : const Color(0xFF1E5CB3),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                                vertical: 14),
                            shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(30)),
                          ),
                        ),
                      ),
                      if (_isNavigating) ...[
                        const SizedBox(width: 8),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            border: Border.all(
                                color: Colors.amber.shade200),
                          ),
                          child: IconButton(
                            icon: const Icon(Icons.skip_next,
                                color: Color(0xFF1E5CB3)),
                            onPressed:
                                _currentStopIndex < stops.length - 1
                                    ? () => setState(
                                        () => _currentStopIndex++)
                                    : null,
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NavStat extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _NavStat(
      {required this.icon, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, size: 16, color: Colors.black38),
        const SizedBox(height: 4),
        Text(value,
            style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.black87)),
        Text(label,
            style: const TextStyle(fontSize: 10, color: Colors.black38)),
      ],
    );
  }
}