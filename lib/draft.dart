/*import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'route_data.dart';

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

  @override
  void initState() {
    super.initState();
    _fadeController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 500));
    _fadeAnimation =
        CurvedAnimation(parent: _fadeController, curve: Curves.easeInOut);
    _fadeController.forward();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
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
    return fare;
  }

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
                      // ── Header ────────────────────────────────────────────
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 16),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFF9C4),
                          border: Border(
                            bottom: BorderSide(
                                color: Colors.amber.shade200),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                GestureDetector(
                                  onTap: () => Navigator.pop(context),
                                  child: const Row(
                                    children: [
                                      Icon(Icons.arrow_back,
                                          color: Color(0xFFB8860B),
                                          size: 20),
                                    ],
                                  ),
                                ),
                                const Spacer(),
                                GestureDetector(
                                  onTap: () => setState(
                                      () => _isFavorite = !_isFavorite),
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
                                Text(
                                  route.title,
                                  style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: route.vehicleColor
                                        .withOpacity(0.1),
                                    borderRadius:
                                        BorderRadius.circular(20),
                                    border: Border.all(
                                        color: route.vehicleColor
                                            .withOpacity(0.4)),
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

                      // ── Route Code Pills ──────────────────────────────────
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
                                child: AnimatedContainer(
                                  duration:
                                      const Duration(milliseconds: 200),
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
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // ── Stats Row ──────────────────────────────────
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
                                _StatCard(
                                  icon: Icons.payments_outlined,
                                  label: 'Fare',
                                  value:
                                      '₱${_computedFare.toStringAsFixed(2)}',
                                  valueColor:
                                      const Color(0xFFB8860B),
                                ),
                              ],
                            ),

                            const SizedBox(height: 20),

                            // ── Description ────────────────────────────────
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

                            // ── Stops Timeline ─────────────────────────────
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

                            // ── Map Preview ────────────────────────────────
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
                            _MapPreview(route: route),

                            const SizedBox(height: 20),

                            // ── Tourist Highlights ─────────────────────────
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
                                        color: const Color(0xFFFFE57F),
                                        borderRadius:
                                            BorderRadius.circular(8),
                                      ),
                                      child: const Icon(
                                          Icons.place_outlined,
                                          size: 16,
                                          color: Color(0xFFB8860B)),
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

              // ── Bottom Bar ────────────────────────────────────────────────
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
                      padding: const EdgeInsets.symmetric(vertical: 16),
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
                      Container(width: 2, height: 8,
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
                            ? Border.all(
                                color: Colors.white, width: 2)
                            : null,
                        boxShadow: (isFirst || isLast)
                            ? [
                                BoxShadow(
                                  color: (isFirst
                                          ? const Color(0xFF1E5CB3)
                                          : const Color(0xFFB8860B))
                                      .withOpacity(0.3),
                                  blurRadius: 4,
                                )
                              ]
                            : null,
                      ),
                    ),
                    if (!isLast)
                      Container(width: 2, height: 8,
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

// ── Map Preview Widget ────────────────────────────────────────────────────────

class _MapPreview extends StatelessWidget {
  final CebuRoute route;
  const _MapPreview({required this.route});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => NavigationScreen(route: route),
        ),
      ),
      child: Container(
        height: 200,
        decoration: BoxDecoration(
          color: const Color(0xFFD4EAF5),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.amber.shade200),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            children: [
              // Map background grid
              CustomPaint(
                size: const Size(double.infinity, 200),
                painter: _MapGridPainter(route: route),
              ),
              // Tap to navigate overlay
              Positioned(
                bottom: 12,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E5CB3),
                    borderRadius: BorderRadius.circular(20),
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
          ),
        ),
      ),
    );
  }
}

class _MapGridPainter extends CustomPainter {
  final CebuRoute route;
  _MapGridPainter({required this.route});

  @override
  void paint(Canvas canvas, Size size) {
    // Grid lines
    final gridPaint = Paint()
      ..color = Colors.lightBlue.shade100
      ..strokeWidth = 1;
    for (double x = 0; x < size.width; x += 30) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 0; y < size.height; y += 30) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    if (route.stops.isEmpty) return;

    // Normalize coordinates to canvas
    final lats = route.stops.map((s) => s.lat).toList();
    final lngs = route.stops.map((s) => s.lng).toList();
    final minLat = lats.reduce((a, b) => a < b ? a : b);
    final maxLat = lats.reduce((a, b) => a > b ? a : b);
    final minLng = lngs.reduce((a, b) => a < b ? a : b);
    final maxLng = lngs.reduce((a, b) => a > b ? a : b);
    final latRange = maxLat - minLat == 0 ? 0.01 : maxLat - minLat;
    final lngRange = maxLng - minLng == 0 ? 0.01 : maxLng - minLng;
    final padding = 30.0;

    Offset toCanvas(RouteStop stop) {
      final x = padding +
          (stop.lng - minLng) / lngRange * (size.width - padding * 2);
      final y = padding +
          (1 - (stop.lat - minLat) / latRange) *
              (size.height - padding * 2);
      return Offset(x, y);
    }

    // Draw route line
    final linePaint = Paint()
      ..color = const Color(0xFF1E5CB3)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final path = Path();
    for (int i = 0; i < route.stops.length; i++) {
      final pt = toCanvas(route.stops[i]);
      if (i == 0) path.moveTo(pt.dx, pt.dy);
      else path.lineTo(pt.dx, pt.dy);
    }
    canvas.drawPath(path, linePaint);

    // Draw stop dots
    for (int i = 0; i < route.stops.length; i++) {
      final pt = toCanvas(route.stops[i]);
      final isFirst = i == 0;
      final isLast = i == route.stops.length - 1;

      canvas.drawCircle(
        pt,
        isFirst || isLast ? 8 : 5,
        Paint()
          ..color = isFirst
              ? const Color(0xFF1E5CB3)
              : isLast
                  ? const Color(0xFFB8860B)
                  : Colors.white,
      );
      canvas.drawCircle(
        pt,
        isFirst || isLast ? 8 : 5,
        Paint()
          ..color = isFirst
              ? const Color(0xFF1E5CB3)
              : isLast
                  ? const Color(0xFFB8860B)
                  : Colors.amber.shade400
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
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
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: valueColor ?? Colors.black87,
              ),
            ),
            Text(
              label,
              style: const TextStyle(
                  fontSize: 10, color: Colors.black38),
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
                color: Colors.black.withOpacity(0.15),
                blurRadius: 20,
                offset: const Offset(0, -4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Handle
              Container(
                width: 40, height: 4,
                decoration: BoxDecoration(
                  color: Colors.amber.shade300,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 20),

              // Title
              const Text(
                'Go To Route',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E5CB3),
                ),
              ),

              const SizedBox(height: 16),

              // Route preview card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.amber.shade200),
                ),
                child: Column(
                  children: [
                    // Map mini preview
                    Container(
                      height: 120,
                      decoration: BoxDecoration(
                        color: const Color(0xFFD4EAF5),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: CustomPaint(
                          size: const Size(double.infinity, 120),
                          painter: _MapGridPainter(route: route),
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
                            color: route.vehicleColor.withOpacity(0.1),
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
                        _ModalStat(Icons.access_time,
                            route.durationLabel),
                        const SizedBox(width: 16),
                        _ModalStat(Icons.straighten,
                            '${route.distanceKm.toStringAsFixed(1)} km'),
                        const SizedBox(width: 16),
                        _ModalStat(Icons.directions_bus,
                            route.vehicleType),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Buttons
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        padding:
                            const EdgeInsets.symmetric(vertical: 14),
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
                            builder: (_) =>
                                NavigationScreen(route: route),
                          ),
                        );
                      },
                      icon: const Icon(Icons.navigation_rounded,
                          size: 18),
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
                        padding:
                            const EdgeInsets.symmetric(vertical: 14),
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

class _NavigationScreenState extends State<NavigationScreen>
    with TickerProviderStateMixin {
  bool _isNavigating = false;
  int _currentStopIndex = 0;
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
    _pulseAnimation = Tween<double>(begin: 0.8, end: 1.2)
        .animate(CurvedAnimation(
            parent: _pulseController, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  double get _progressPercent =>
      widget.route.stops.isEmpty
          ? 0
          : _currentStopIndex / (widget.route.stops.length - 1);

  double get _remainingKm =>
      widget.route.distanceKm * (1 - _progressPercent);

  double get _remainingMinutes =>
      widget.route.estimatedMinutes * (1 - _progressPercent);

  @override
Widget build(BuildContext context) {
  final route = widget.route;
  final stops = route.stops;
  final nextStop = _currentStopIndex < stops.length - 1
      ? stops[_currentStopIndex + 1]
      : null;

  return Scaffold(
    backgroundColor: const Color(0xFF1A2744),
    body: Stack(
      children: [
        // ── Map fills entire screen ──────────────────────────────────────
        Positioned.fill(
          child: CustomPaint(
            painter: _NavigationMapPainter(
              route: route,
              currentStopIndex: _currentStopIndex,
              isNavigating: _isNavigating,
            ),
          ),
        ),

        // ── Top Bar — always on top ──────────────────────────────────────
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
                  // Back Button
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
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

                  // Route info pill
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.15),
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
                              color: route.vehicleColor.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(10),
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

        // ── Next stop card — shows when navigating ───────────────────────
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
                    color: const Color(0xFF1E5CB3).withOpacity(0.4),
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
                          style: TextStyle(
                              color: Colors.white70, fontSize: 11),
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
                    '${(widget.route.distanceKm / stops.length).toStringAsFixed(1)} km',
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

        // ── Bottom Panel ─────────────────────────────────────────────────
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
                  color: Colors.black.withOpacity(0.15),
                  blurRadius: 16,
                  offset: const Offset(0, -4),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Handle
                Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.amber.shade300,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(height: 16),

                // ETA + Distance + Stop row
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

                // Progress bar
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

                // Stop chips — scrollable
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
                          onTap: () =>
                              setState(() => _currentStopIndex = i),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              color: current
                                  ? const Color(0xFF1E5CB3)
                                  : passed
                                      ? Colors.green.shade100
                                      : Colors.white,
                              borderRadius: BorderRadius.circular(16),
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

                // Control buttons
                Row(
                  children: [
                    // Recenter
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
                        onPressed: () {},
                      ),
                    ),

                    const SizedBox(width: 8),

                    // Prev stop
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
                              ? () => setState(
                                  () => _currentStopIndex--)
                              : null,
                        ),
                      ),

                    if (_isNavigating) const SizedBox(width: 8),

                    // Start / Stop
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          HapticFeedback.mediumImpact();
                          setState(() {
                            _isNavigating = !_isNavigating;
                            if (!_isNavigating) {
                              _currentStopIndex = 0;
                            }
                          });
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
            style:
                const TextStyle(fontSize: 10, color: Colors.black38)),
      ],
    );
  }
}

class _NavigationMapPainter extends CustomPainter {
  final CebuRoute route;
  final int currentStopIndex;
  final bool isNavigating;

  _NavigationMapPainter({
    required this.route,
    required this.currentStopIndex,
    required this.isNavigating,
  });

  @override
  void paint(Canvas canvas, Size size) {
    // Dark map background
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Paint()..color = const Color(0xFF1A2744),
    );

    // Grid
    final gridPaint = Paint()
      ..color = const Color(0xFF243560)
      ..strokeWidth = 1;
    for (double x = 0; x < size.width; x += 40) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), gridPaint);
    }
    for (double y = 0; y < size.height; y += 40) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), gridPaint);
    }

    if (route.stops.isEmpty) return;

    final lats = route.stops.map((s) => s.lat).toList();
    final lngs = route.stops.map((s) => s.lng).toList();
    final minLat = lats.reduce((a, b) => a < b ? a : b);
    final maxLat = lats.reduce((a, b) => a > b ? a : b);
    final minLng = lngs.reduce((a, b) => a < b ? a : b);
    final maxLng = lngs.reduce((a, b) => a > b ? a : b);
    final latRange = maxLat - minLat == 0 ? 0.01 : maxLat - minLat;
    final lngRange = maxLng - minLng == 0 ? 0.01 : maxLng - minLng;
    final padding = 60.0;
    final bottomPad = size.height * 0.45;

    Offset toCanvas(RouteStop stop) {
      final x = padding +
          (stop.lng - minLng) / lngRange *
              (size.width - padding * 2);
      final y = padding +
          (1 - (stop.lat - minLat) / latRange) *
              (size.height - bottomPad - padding);
      return Offset(x, y);
    }

    // Completed path (green)
    if (currentStopIndex > 0) {
      final donePaint = Paint()
        ..color = Colors.green.shade400
        ..strokeWidth = 5
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round;
      final donePath = Path();
      donePath.moveTo(
          toCanvas(route.stops[0]).dx, toCanvas(route.stops[0]).dy);
      for (int i = 1; i <= currentStopIndex; i++) {
        donePath.lineTo(
            toCanvas(route.stops[i]).dx, toCanvas(route.stops[i]).dy);
      }
      canvas.drawPath(donePath, donePaint);
    }

    // Remaining path (blue)
    final remainPaint = Paint()
      ..color = const Color(0xFF4A90D9)
      ..strokeWidth = 4
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    final remainPath = Path();
    final startIdx =
        currentStopIndex < route.stops.length ? currentStopIndex : 0;
    remainPath.moveTo(toCanvas(route.stops[startIdx]).dx,
        toCanvas(route.stops[startIdx]).dy);
    for (int i = startIdx + 1; i < route.stops.length; i++) {
      remainPath.lineTo(
          toCanvas(route.stops[i]).dx, toCanvas(route.stops[i]).dy);
    }
    canvas.drawPath(remainPath, remainPaint);

    // Stop dots
    for (int i = 0; i < route.stops.length; i++) {
      final pt = toCanvas(route.stops[i]);
      final isFirst = i == 0;
      final isLast = i == route.stops.length - 1;
      final isCurrent = i == currentStopIndex && isNavigating;
      final isPassed = i < currentStopIndex;

      Color dotColor = isPassed
          ? Colors.green.shade400
          : isCurrent
              ? Colors.white
              : const Color(0xFF4A90D9);

      canvas.drawCircle(pt, isFirst || isLast ? 10 : 7,
          Paint()..color = dotColor);
      canvas.drawCircle(
          pt,
          isFirst || isLast ? 10 : 7,
          Paint()
            ..color = isCurrent
                ? const Color(0xFF1E5CB3)
                : Colors.white.withOpacity(0.3)
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2);

      // Label
      final tp = TextPainter(
        text: TextSpan(
          text: route.stops[i].name,
          style: TextStyle(
            color: isPassed
                ? Colors.green.shade300
                : isCurrent
                    ? Colors.white
                    : Colors.white70,
            fontSize: isFirst || isLast ? 12 : 10,
            fontWeight: isCurrent || isFirst || isLast
                ? FontWeight.bold
                : FontWeight.normal,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      tp.paint(canvas, Offset(pt.dx + 12, pt.dy - 6));
    }

    // Current location pulse
    if (isNavigating && currentStopIndex < route.stops.length) {
      final pt = toCanvas(route.stops[currentStopIndex]);
      canvas.drawCircle(pt, 16,
          Paint()..color = Colors.white.withOpacity(0.2));
      canvas.drawCircle(pt, 10,
          Paint()..color = Colors.white.withOpacity(0.5));
      canvas.drawCircle(
          pt, 6, Paint()..color = const Color(0xFF1E5CB3));
    }
  }

  @override
  bool shouldRepaint(covariant _NavigationMapPainter old) =>
      old.currentStopIndex != currentStopIndex ||
      old.isNavigating != isNavigating;
}
*/