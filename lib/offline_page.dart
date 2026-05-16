import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class OfflinePage extends StatefulWidget {
  const OfflinePage({super.key});

  @override
  State<OfflinePage> createState() => _OfflinePageState();
}

class _OfflinePageState extends State<OfflinePage> {
  int _selectedIndex = 2; // schedule tab active

  List<SavedRoute> _downloadedRoutes = [];

  final List<SavedRoute> _availableRoutes = [
    SavedRoute(
      id: '01b_sm_pier1',
      name: 'Route 01B – SM → Pier 1',
      from: 'SM City Cebu',
      to: 'Pier 1',
      sizeMb: 1.2,
      vehicleType: 'PUJ',
      vehicleColor: const Color(0xFF1E5CB3),
    ),
    SavedRoute(
      id: 'ceres_oslob',
      name: 'Ceres – Cebu → Oslob',
      from: 'Cebu',
      to: 'Oslob',
      sizeMb: 0.9,
      vehicleType: 'Ceres Bus',
      vehicleColor: const Color(0xFF2E7D32),
    ),
    SavedRoute(
      id: 'ferry_hagnaya_bantayan',
      name: 'Ferry – Hagnaya → Bantayan',
      from: 'Hagnaya',
      to: 'Bantayan',
      sizeMb: 1.4,
      vehicleType: 'Ferry',
      vehicleColor: Colors.teal,
    ),
    SavedRoute(
      id: 'r03_lahug_ayala',
      name: 'Route 03 – Lahug → Ayala',
      from: 'Lahug',
      to: 'Ayala',
      sizeMb: 0.8,
      vehicleType: 'PUJ',
      vehicleColor: const Color(0xFF1E5CB3),
    ),
    SavedRoute(
      id: 'vhire_cebu_moalboal',
      name: 'V-Hire – Cebu → Moalboal',
      from: 'Cebu',
      to: 'Moalboal',
      sizeMb: 1.1,
      vehicleType: 'V-Hire',
      vehicleColor: const Color(0xFFB8860B),
    ),
    SavedRoute(
      id: 'ferry_cebu_bohol',
      name: 'Ferry – Cebu → Bohol',
      from: 'Cebu',
      to: 'Bohol',
      sizeMb: 1.4,
      vehicleType: 'Ferry',
      vehicleColor: Colors.teal,
    ),
    SavedRoute(
      id: 'ceres_danao',
      name: 'Ceres Bus – Cebu → Danao',
      from: 'Cebu City',
      to: 'Danao',
      sizeMb: 0.9,
      vehicleType: 'Ceres Bus',
      vehicleColor: const Color(0xFF2E7D32),
    ),
  ];

  final Map<String, double> _downloadProgress = {};

  @override
  void initState() {
    super.initState();
    _loadSavedRoutes();
  }

  Future<void> _loadSavedRoutes() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getStringList('offline_routes') ?? [];
    if (!mounted) return;
    setState(() {
      _downloadedRoutes = saved
          .map((s) => SavedRoute.fromJson(jsonDecode(s)))
          .toList();
    });
  }

  Future<void> _persistRoutes() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
      'offline_routes',
      _downloadedRoutes.map((r) => jsonEncode(r.toJson())).toList(),
    );
  }

  bool _isDownloaded(String id) => _downloadedRoutes.any((r) => r.id == id);
  bool _isDownloading(String id) => _downloadProgress.containsKey(id);

  List<SavedRoute> get _notDownloaded => _availableRoutes
      .where((r) => !_isDownloaded(r.id) && !_isDownloading(r.id))
      .toList();

  List<SavedRoute> get _currentlyDownloading => _availableRoutes
      .where((r) => _isDownloading(r.id))
      .toList();

  void _startDownload(SavedRoute route) {
    setState(() => _downloadProgress[route.id] = 0.0);

    Future.doWhile(() async {
      await Future.delayed(const Duration(milliseconds: 100));
      if (!mounted) return false;
      final current = _downloadProgress[route.id] ?? 0;
      if (current >= 1.0) {
        setState(() {
          _downloadProgress.remove(route.id);
          _downloadedRoutes.add(route.copyWith(downloadedAt: DateTime.now()));
        });
        _persistRoutes();
        return false;
      }
      setState(() => _downloadProgress[route.id] = current + 0.06);
      return true;
    });
  }

  /// Called from NavigationScreen when user favorites a route
  Future<void> saveFavoriteRoute(SavedRoute route) async {
    if (_isDownloaded(route.id)) return;
    // Immediately add as downloaded (favorited from nav)
    setState(() {
      _downloadedRoutes.add(route.copyWith(downloadedAt: DateTime.now()));
    });
    await _persistRoutes();
  }

  void _deleteRoute(SavedRoute route) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFFFFFDE7),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Remove Route',
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87)),
        content: Text(
          'Remove "${route.name}" from offline storage?',
          style: const TextStyle(color: Colors.black54, fontSize: 13),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: Colors.black45)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() => _downloadedRoutes.removeWhere((r) => r.id == route.id));
              _persistRoutes();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.shade400,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            ),
            child: const Text('Remove', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  double get _totalSizeMb =>
      _downloadedRoutes.fold(0.0, (sum, r) => sum + r.sizeMb);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFDE7),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header with back button ──────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Back button
                  GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.amber.shade200),
                      ),
                      child: const Icon(Icons.arrow_back,
                          color: Color(0xFFB8860B), size: 20),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Offline routes',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFB8860B),
                          ),
                        ),
                        const SizedBox(height: 2),
                        const Text(
                          'Access routes without Internet',
                          style: TextStyle(fontSize: 12, color: Colors.black54),
                        ),
                      ],
                    ),
                  ),
                  // + Add more button
                  GestureDetector(
                    onTap: () {},
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFE57F),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.amber.shade300),
                      ),
                      child: const Text(
                        '+ Add more',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFB8860B),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),

                    if (_downloadedRoutes.isNotEmpty ||
                        _currentlyDownloading.isNotEmpty) ...[
                      const Text(
                        'DOWNLOADED',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1E5CB3),
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 10),

                      ..._downloadedRoutes.map(
                        (r) => _DownloadedCard(
                          route: r,
                          onDelete: () => _deleteRoute(r),
                          timeAgo: _timeAgo(r.downloadedAt),
                        ),
                      ),

                      ..._currentlyDownloading.map(
                        (r) => _DownloadingCard(
                          route: r,
                          progress: _downloadProgress[r.id] ?? 0,
                        ),
                      ),

                      const SizedBox(height: 20),
                    ],

                    if (_notDownloaded.isNotEmpty) ...[
                      const Text(
                        'AVAILABLE TO DOWNLOAD',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1E5CB3),
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 10),

                      ..._notDownloaded.map(
                        (r) => _AvailableCard(
                          route: r,
                          onDownload: () => _startDownload(r),
                        ),
                      ),
                    ],

                    if (_downloadedRoutes.isEmpty &&
                        _currentlyDownloading.isEmpty &&
                        _notDownloaded.isEmpty)
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 40),
                          child: Column(
                            children: [
                              Icon(Icons.wifi_off_rounded,
                                  size: 48, color: Colors.amber.shade300),
                              const SizedBox(height: 12),
                              const Text('No routes available',
                                  style: TextStyle(
                                      fontSize: 15,
                                      color: Colors.black45,
                                      fontWeight: FontWeight.w500)),
                            ],
                          ),
                        ),
                      ),

                    if (_downloadedRoutes.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 8, bottom: 8),
                        child: Text(
                          '${_downloadedRoutes.length} route${_downloadedRoutes.length == 1 ? '' : 's'} downloaded • ${_totalSizeMb.toStringAsFixed(1)} MB used',
                          style: const TextStyle(
                              fontSize: 11, color: Colors.black38),
                        ),
                      ),

                    const SizedBox(height: 20),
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

  String _timeAgo(DateTime? dt) {
    if (dt == null) return 'recently';
    final diff = DateTime.now().difference(dt);
    if (diff.inDays >= 1) return 'Updated ${diff.inDays}d ago';
    if (diff.inHours >= 1) return 'Updated ${diff.inHours}h ago';
    return 'Updated just now';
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
        border: Border(top: BorderSide(color: Colors.amber.shade200, width: 1)),
      ),
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (index) {
          final isActive = _selectedIndex == index;
          return GestureDetector(
            onTap: () {
              if (index == _selectedIndex) return;
              Navigator.pushReplacementNamed(context, navRoutes[index]);
            },
            child: Icon(items[index].icon,
                size: 28,
                color: isActive ? const Color(0xFFB8860B) : Colors.black38),
          );
        }),
      ),
    );
  }
}

// ── Downloaded Card ───────────────────────────────────────────────────────────

class _DownloadedCard extends StatelessWidget {
  final SavedRoute route;
  final VoidCallback onDelete;
  final String timeAgo;

  const _DownloadedCard({
    required this.route,
    required this.onDelete,
    required this.timeAgo,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.amber.shade100),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 6,
              offset: const Offset(0, 2)),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: route.vehicleColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(Icons.route_rounded, color: route.vehicleColor, size: 20),
          ),
          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(route.name,
                    style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87)),
                Text('${route.from} → ${route.to}',
                    style: const TextStyle(fontSize: 11, color: Colors.black45)),
                Text(timeAgo,
                    style: const TextStyle(fontSize: 10, color: Colors.black38)),
                const SizedBox(height: 4),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: 1.0,
                    backgroundColor: Colors.amber.shade100,
                    color: const Color(0xFFB8860B),
                    minHeight: 3,
                  ),
                ),
                const SizedBox(height: 2),
                Text('${route.sizeMb.toStringAsFixed(1)} MB',
                    style: const TextStyle(fontSize: 10, color: Colors.black38)),
              ],
            ),
          ),
          const SizedBox(width: 12),

          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.green.shade200),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.check_circle_outline,
                        size: 12, color: Colors.green.shade600),
                    const SizedBox(width: 4),
                    Text('Ready',
                        style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: Colors.green.shade700)),
                  ],
                ),
              ),
              const SizedBox(height: 6),
              GestureDetector(
                onTap: onDelete,
                child: const Icon(Icons.delete_outline,
                    size: 18, color: Colors.black38),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ── Downloading Card ──────────────────────────────────────────────────────────

class _DownloadingCard extends StatelessWidget {
  final SavedRoute route;
  final double progress;

  const _DownloadingCard({required this.route, required this.progress});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.amber.shade100),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: route.vehicleColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(Icons.route_rounded, color: route.vehicleColor, size: 20),
          ),
          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(route.name,
                    style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87)),
                Text('${route.from} → ${route.to}',
                    style: const TextStyle(fontSize: 11, color: Colors.black45)),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: progress,
                    backgroundColor: Colors.amber.shade100,
                    color: const Color(0xFF1E5CB3),
                    minHeight: 4,
                  ),
                ),
                const SizedBox(height: 2),
                Text('Downloading...${(progress * 100).toInt()}%',
                    style: const TextStyle(fontSize: 10, color: Colors.black38)),
              ],
            ),
          ),
          const SizedBox(width: 12),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: const Color(0xFF1E5CB3),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              '${(progress * 100).toInt()}%',
              style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Available Route Card ──────────────────────────────────────────────────────

class _AvailableCard extends StatelessWidget {
  final SavedRoute route;
  final VoidCallback onDownload;

  const _AvailableCard({required this.route, required this.onDownload});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: Colors.amber.shade100),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 6,
              offset: const Offset(0, 2)),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: route.vehicleColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(Icons.route_rounded, color: route.vehicleColor, size: 20),
          ),
          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(route.name,
                    style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87)),
                Text('${route.from} → ${route.to}',
                    style: const TextStyle(fontSize: 11, color: Colors.black45)),
                Text('${route.sizeMb.toStringAsFixed(1)} MB',
                    style: const TextStyle(fontSize: 10, color: Colors.black38)),
              ],
            ),
          ),
          const SizedBox(width: 8),

          GestureDetector(
            onTap: onDownload,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFF1E5CB3),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.download_rounded, color: Colors.white, size: 14),
                  SizedBox(width: 4),
                  Text('Save',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Data Model ────────────────────────────────────────────────────────────────

class SavedRoute {
  final String id;
  final String name;
  final String from;
  final String to;
  final double sizeMb;
  final String vehicleType;
  final Color vehicleColor;
  final DateTime? downloadedAt;

  const SavedRoute({
    required this.id,
    required this.name,
    required this.from,
    required this.to,
    required this.sizeMb,
    required this.vehicleType,
    required this.vehicleColor,
    this.downloadedAt,
  });

  SavedRoute copyWith({DateTime? downloadedAt}) => SavedRoute(
        id: id,
        name: name,
        from: from,
        to: to,
        sizeMb: sizeMb,
        vehicleType: vehicleType,
        vehicleColor: vehicleColor,
        downloadedAt: downloadedAt ?? this.downloadedAt,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'from': from,
        'to': to,
        'sizeMb': sizeMb,
        'vehicleType': vehicleType,
        'vehicleColorValue': vehicleColor.value,
        'downloadedAt': downloadedAt?.toIso8601String(),
      };

  factory SavedRoute.fromJson(Map<String, dynamic> json) => SavedRoute(
        id: json['id'] as String,
        name: json['name'] as String,
        from: json['from'] as String,
        to: json['to'] as String,
        sizeMb: (json['sizeMb'] as num).toDouble(),
        vehicleType: json['vehicleType'] as String,
        vehicleColor: Color(json['vehicleColorValue'] as int),
        downloadedAt: json['downloadedAt'] != null
            ? DateTime.tryParse(json['downloadedAt'] as String)
            : null,
      );
}

class _NavItem {
  final IconData icon;
  const _NavItem({required this.icon});
}