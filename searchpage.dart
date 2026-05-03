import 'package:flutter/material.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  int _selectedIndex = 1;
  final TextEditingController _searchController = TextEditingController();
  Set<String> _selectedTags = {};

  final List<_RouteData> _routes = [
    _RouteData(code: '01C', title: 'Private to Colon', stops: 'Private → Colon', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: '01K', title: 'Urgello to Parkmall', stops: 'Urgello → Parkmall', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: '02B', title: 'South Bus Terminal to Colon', stops: 'South Bus Terminal → Colon', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: '03A', title: 'Mabolo to Carbon', stops: 'Mabolo → Carbon', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: '03B', title: 'Mabolo to Carbon', stops: 'Mabolo → Carbon', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: '03L', title: 'Mabolo to Carbon', stops: 'Mabolo → Carbon', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: '03Q', title: 'Ayala to SM', stops: 'Ayala → SM', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: '04B', title: 'Lahug to Carbon', stops: 'Lahug → Carbon', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: '04H', title: 'Plaza Housing to Carbon', stops: 'Plaza Housing → Carbon', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: '04I', title: 'Plaza Housing to Carbon', stops: 'Plaza Housing → Carbon', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: '04L', title: 'Lahug to Ayala', stops: 'Lahug → Ayala', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: '04M', title: 'Lahug to Ayala', stops: 'Lahug → Ayala', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: '06B', title: 'Guadalupe to Carbon', stops: 'Guadalupe → Carbon', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: '06C', title: 'Guadalupe to Carbon', stops: 'Guadalupe → Carbon', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: '06G', title: 'Guadalupe to Tabo-an', stops: 'Guadalupe → Tabo-an', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: '06H', title: 'Guadalupe to SM', stops: 'Guadalupe → SM', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: '07B', title: 'Banawa to Carbon', stops: 'Banawa → Carbon', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: '08F', title: 'Alumnos to SM', stops: 'Alumnos → SM', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: '09C', title: 'Basak to Colon', stops: 'Basak → Colon', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: '09F', title: 'Basak to Ibabao', stops: 'Basak → Ibabao', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: '09G', title: 'Basak to Colon', stops: 'Basak → Colon', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: '10F', title: 'Bulacao to Colon', stops: 'Bulacao → Colon', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: '10G', title: 'Pardo to Magallanes', stops: 'Pardo → Magallanes', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: '10H', title: 'Bulacao to SM', stops: 'Bulacao → SM', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: '10M', title: 'Bulacao to SM', stops: 'Bulacao → SM', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: '11A', title: 'Inayawan to Colon', stops: 'Inayawan → Colon', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: '12D', title: 'Labangon to Colon', stops: 'Labangon → Colon', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: '12G', title: 'Labangon to SM', stops: 'Labangon → SM', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: '12I', title: 'Labangon to SM', stops: 'Labangon → SM', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: '12L', title: 'Labangon to Ayala', stops: 'Labangon → Ayala', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: '13B', title: 'Talamban to Carbon', stops: 'Talamban → Carbon', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: '13C', title: 'Talamban to Colon', stops: 'Talamban → Colon', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: '13H', title: 'Pit-os to Mandaue', stops: 'Pit-os → Mandaue', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: '14D', title: 'Ayala to Colon', stops: 'Ayala → Colon', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: '17B', title: 'Apas to Carbon', stops: 'Apas → Carbon', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: '17C', title: 'Apas to Carbon', stops: 'Apas → Carbon', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: '17D', title: 'Apas to Carbon', stops: 'Apas → Carbon', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: '20A', title: 'Ayala to Mandaue', stops: 'Ayala → Mandaue', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: '21A', title: 'Mandaue to Cathedral', stops: 'Mandaue → Cathedral', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: '22A', title: 'Mandaue to Cathedral', stops: 'Mandaue → Cathedral', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: '22D', title: 'Mandaue to Cathedral', stops: 'Mandaue → Cathedral', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: '22I', title: 'Mandaue to Gaisano Country Mall', stops: 'Mandaue → Gaisano Country Mall', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: '23D', title: 'Parkmall to Opon', stops: 'Parkmall → Opon', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: '62B', title: 'Pit-os to Carbon', stops: 'Pit-os → Carbon', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: 'MI-01A', title: 'Mactan to Punta Engano', stops: 'Mactan → Punta Engano', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: 'MI-02B', title: 'Mandaue to Parkmall', stops: 'Mandaue → Parkmall', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: 'MI-03A', title: 'Cordova to Lapu-lapu', stops: 'Cordova → Lapu-lapu', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: 'MI-03B', title: 'Mactan to Cordova', stops: 'Mactan → Cordova', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: 'MI-04A', title: 'Mactan to Tamiya', stops: 'Mactan → Tamiya', tags: ['Student', 'PWD', 'Senior']),
    _RouteData(code: 'MI-05A', title: 'Mactan to Opon', stops: 'Mactan → Opon', tags: ['Student', 'PWD', 'Senior']),
  ];

  List<_RouteData> get _filtered {
    final query = _searchController.text.toLowerCase();
    return _routes.where((r) {
      final matchesSearch = query.isEmpty ||
          r.title.toLowerCase().contains(query) ||
          r.code.toLowerCase().contains(query) ||
          r.stops.toLowerCase().contains(query);
      final matchesTag = _selectedTags.isEmpty ||
          r.tags.any((tag) => _selectedTags.contains(tag));
      return matchesSearch && matchesTag;
    }).toList();
  }

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _toggleTag(String tag) {
    setState(() {
      if (_selectedTags.contains(tag)) {
        _selectedTags.remove(tag);
      } else {
        _selectedTags.add(tag);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filtered;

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
                      'Search Routes',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1E5CB3),
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Find your jeepney, bus or v-hire route',
                      style: TextStyle(fontSize: 13, color: Colors.black54),
                    ),

                    const SizedBox(height: 20),

                    // Search Bar
                    TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: 'Search route or destination...',
                        hintStyle: const TextStyle(color: Colors.black38),
                        prefixIcon: const Icon(Icons.search_rounded,
                            color: Color(0xFFB8860B)),
                        suffixIcon: _searchController.text.isNotEmpty
                            ? GestureDetector(
                                onTap: () {
                                  _searchController.clear();
                                  setState(() {});
                                },
                                child: const Icon(Icons.close,
                                    color: Colors.black38),
                              )
                            : null,
                        filled: true,
                        fillColor: Colors.white,
                        contentPadding:
                            const EdgeInsets.symmetric(vertical: 14),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide:
                              BorderSide(color: Colors.amber.shade200),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide:
                              BorderSide(color: Colors.amber.shade200),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide:
                              const BorderSide(color: Color(0xFF1E5CB3)),
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Filter Tag Buttons
                    Row(
                      children: [
                        _buildTagFilter('Student', '🎓'),
                        const SizedBox(width: 8),
                        _buildTagFilter('PWD', '♿'),
                        const SizedBox(width: 8),
                        _buildTagFilter('Senior', '👴'),
                        const Spacer(),
                        if (_selectedTags.isNotEmpty)
                          GestureDetector(
                            onTap: () =>
                                setState(() => _selectedTags.clear()),
                            child: const Text(
                              'Clear',
                              style: TextStyle(
                                fontSize: 12,
                                color: Color(0xFF1E5CB3),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    // Results label
                    Text(
                      _searchController.text.isEmpty && _selectedTags.isEmpty
                          ? 'ALL ROUTES (${_routes.length})'
                          : 'RESULTS (${filtered.length})',
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                        letterSpacing: 1.2,
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Route Cards or Empty State
                    filtered.isEmpty
                        ? Center(
                            child: Padding(
                              padding: const EdgeInsets.only(top: 40),
                              child: Column(
                                children: [
                                  Icon(Icons.search_off_rounded,
                                      size: 60,
                                      color: Colors.amber.shade200),
                                  const SizedBox(height: 12),
                                  const Text(
                                    'No routes found',
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.black45,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          )
                        : Column(
                            children: filtered
                                .map((route) => _buildRouteCard(route))
                                .toList(),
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

  Widget _buildTagFilter(String tag, String emoji) {
    final isSelected = _selectedTags.contains(tag);
    return GestureDetector(
      onTap: () => _toggleTag(tag),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFB8860B) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected
                ? const Color(0xFFB8860B)
                : Colors.amber.shade300,
          ),
        ),
        child: Row(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 14)),
            const SizedBox(width: 6),
            Text(
              tag,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color:
                    isSelected ? Colors.white : const Color(0xFFB8860B),
              ),
            ),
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
          Row(
            children: [
              const Icon(Icons.route_rounded, size: 14, color: Colors.black38),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  route.stops,
                  style:
                      const TextStyle(fontSize: 13, color: Colors.black54),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Tag Pills Row
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: route.tags.map((tag) {
              final isTagSelected = _selectedTags.contains(tag);
              return Padding(
                padding: const EdgeInsets.only(left: 6),
                child: GestureDetector(
                  onTap: () => _toggleTag(tag),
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
    );
  }

  Widget _buildBottomNavBar(BuildContext context) {
    final items = [
      _NavItem(icon: Icons.home_rounded, label: 'Home'),
      _NavItem(icon: Icons.search_rounded, label: 'Search'),
      _NavItem(icon: Icons.credit_card_rounded, label: 'Card'),
      _NavItem(icon: Icons.person_rounded, label: 'Profile'),
    ];

    final navRoutes = ['/home', '/search', '/card', '/profile'];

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
              if (index != _selectedIndex) {
                Navigator.pushNamed(context, navRoutes[index]);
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