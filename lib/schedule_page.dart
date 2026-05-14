import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class SchedulePage extends StatefulWidget {
  const SchedulePage({super.key});

  @override
  State<SchedulePage> createState() => _SchedulePageState();
}

class _SchedulePageState extends State<SchedulePage> {
  int _selectedIndex = 2;
  String _selectedVehicle = 'Ceres Bus';
  String? _selectedScheduleId;

  final List<String> _vehicleTypes = [
    'Ceres Bus',
    'Ferry',
    'V-Hire',
  ];

  final Map<String, List<_ScheduleData>> _schedules = {
    'Ceres Bus': [
      _ScheduleData(
        id: 'cb1',
        destination: 'Cebu City → Dumaguete',
        travelTime: '4-5 hours',
        returnTrip: 'South Bus Terminal to Dumaguete',
        departureTimes: ['5:00 AM', '6:00 AM', '7:00 AM', '8:00 AM', '9:00 AM', '10:00 AM', '12:00 PM', '2:00 PM', '4:00 PM'],
        terminal: 'South Bus Terminal',
        type: 'Aircon',
      ),
      _ScheduleData(
        id: 'cb2',
        destination: 'Cebu City → Oslob',
        travelTime: '3-4 hours',
        returnTrip: 'South Bus Terminal to Oslob',
        departureTimes: ['5:00 AM', '6:30 AM', '8:00 AM', '10:00 AM', '12:00 PM', '2:00 PM'],
        terminal: 'South Bus Terminal',
        type: 'Aircon',
      ),
      _ScheduleData(
        id: 'cb3',
        destination: 'Cebu City → Moalboal',
        travelTime: '2-3 hours',
        returnTrip: 'South Bus Terminal to Moalboal',
        departureTimes: ['5:00 AM', '6:00 AM', '7:00 AM', '8:00 AM', '9:00 AM', '10:00 AM', '11:00 AM', '12:00 PM', '1:00 PM', '2:00 PM', '3:00 PM', '4:00 PM'],
        terminal: 'South Bus Terminal',
        type: 'Aircon',
      ),
      _ScheduleData(
        id: 'cb4',
        destination: 'Cebu City → Bato',
        travelTime: '3.5-4.5 hours',
        returnTrip: 'South Bus Terminal to Bato via Oslob',
        departureTimes: ['5:00 AM', '7:00 AM', '9:00 AM', '11:00 AM', '1:00 PM', '3:00 PM'],
        terminal: 'South Bus Terminal',
        type: 'Aircon',
      ),
      _ScheduleData(
        id: 'cb5',
        destination: 'Cebu City → Santander',
        travelTime: '4-5 hours',
        returnTrip: 'South Bus Terminal to Santander',
        departureTimes: ['5:00 AM', '7:00 AM', '9:00 AM', '12:00 PM', '2:00 PM'],
        terminal: 'South Bus Terminal',
        type: 'Aircon',
      ),
      _ScheduleData(
        id: 'cb6',
        destination: 'Cebu City → Danao',
        travelTime: '1-1.5 hours',
        returnTrip: 'North Bus Terminal to Danao',
        departureTimes: ['5:00 AM', '6:00 AM', '7:00 AM', '8:00 AM', '9:00 AM', '10:00 AM', '11:00 AM', '12:00 PM', '1:00 PM', '2:00 PM', '3:00 PM', '4:00 PM', '5:00 PM'],
        terminal: 'North Bus Terminal',
        type: 'Aircon',
      ),
      _ScheduleData(
        id: 'cb7',
        destination: 'Cebu City → Bogo',
        travelTime: '2.5-3 hours',
        returnTrip: 'North Bus Terminal to Bogo',
        departureTimes: ['5:00 AM', '6:00 AM', '7:00 AM', '8:00 AM', '10:00 AM', '12:00 PM', '2:00 PM', '4:00 PM'],
        terminal: 'North Bus Terminal',
        type: 'Aircon',
      ),
      _ScheduleData(
        id: 'cb8',
        destination: 'Cebu City → Hagnaya',
        travelTime: '3-3.5 hours',
        returnTrip: 'North Bus Terminal to Hagnaya (for San Remigio)',
        departureTimes: ['5:00 AM', '6:00 AM', '7:00 AM', '8:00 AM', '9:00 AM', '10:00 AM', '11:00 AM', '12:00 PM', '1:00 PM', '2:00 PM', '3:00 PM'],
        terminal: 'North Bus Terminal',
        type: 'Aircon',
      ),
      _ScheduleData(
        id: 'cb9',
        destination: 'Cebu City → Maya',
        travelTime: '3.5-4 hours',
        returnTrip: 'North Bus Terminal to Maya (for Malapascua)',
        departureTimes: ['5:00 AM', '6:00 AM', '8:00 AM', '10:00 AM', '12:00 PM', '2:00 PM'],
        terminal: 'North Bus Terminal',
        type: 'Aircon',
      ),
      _ScheduleData(
        id: 'cb10',
        destination: 'Cebu City → Toledo',
        travelTime: '1.5-2 hours',
        returnTrip: 'South Bus Terminal to Toledo',
        departureTimes: ['5:00 AM', '6:00 AM', '7:00 AM', '8:00 AM', '9:00 AM', '10:00 AM', '11:00 AM', '12:00 PM', '1:00 PM', '2:00 PM', '3:00 PM', '4:00 PM', '5:00 PM'],
        terminal: 'South Bus Terminal',
        type: 'Aircon',
      ),
    ],
    'Ferry': [
      _ScheduleData(
        id: 'f1',
        destination: 'Cebu → Bohol (Tagbilaran)',
        travelTime: '2 hours (Fast Craft)',
        returnTrip: 'Pier 1 to Tagbilaran Port',
        departureTimes: ['6:00 AM', '8:00 AM', '10:00 AM', '12:00 PM', '2:00 PM', '4:00 PM', '6:00 PM'],
        terminal: 'Pier 1, Cebu City',
        type: 'Fast Craft',
      ),
      _ScheduleData(
        id: 'f2',
        destination: 'Cebu → Leyte (Ormoc)',
        travelTime: '2.5 hours (Fast Craft)',
        returnTrip: 'Pier 1 to Ormoc Port',
        departureTimes: ['6:00 AM', '9:00 AM', '12:00 PM', '3:00 PM', '6:00 PM'],
        terminal: 'Pier 1, Cebu City',
        type: 'Fast Craft',
      ),
      _ScheduleData(
        id: 'f3',
        destination: 'Cebu → Camotes Island',
        travelTime: '2 hours',
        returnTrip: 'Danao Port to Consuelo Port',
        departureTimes: ['7:00 AM', '9:00 AM', '11:00 AM', '1:00 PM', '3:00 PM'],
        terminal: 'Danao Port',
        type: 'Ferry',
      ),
      _ScheduleData(
        id: 'f4',
        destination: 'Cebu → Negros (Sibulan)',
        travelTime: '30 minutes',
        returnTrip: 'Liloan Port to Sibulan Port',
        departureTimes: ['Every 30-45 mins, 5:00 AM - 8:00 PM'],
        terminal: 'Liloan Port',
        type: 'Ferry',
      ),
      _ScheduleData(
        id: 'f5',
        destination: 'Cebu → Leyte (Palompon)',
        travelTime: '4 hours',
        returnTrip: 'Danao Port to Palompon',
        departureTimes: ['8:00 AM', '2:00 PM'],
        terminal: 'Danao Port',
        type: 'RORO',
      ),
      _ScheduleData(
        id: 'f6',
        destination: 'Cebu → Bohol (Tubigon)',
        travelTime: '1.5 hours (Fast Craft)',
        returnTrip: 'Hagnaya Port to Tubigon',
        departureTimes: ['6:00 AM', '8:30 AM', '11:00 AM', '1:30 PM', '4:00 PM'],
        terminal: 'Hagnaya Port',
        type: 'Fast Craft',
      ),
      _ScheduleData(
        id: 'f7',
        destination: 'Cebu → Manila (Overnight)',
        travelTime: '20-22 hours',
        returnTrip: 'Pier 4 to Manila North Harbor',
        departureTimes: ['Mon', 'Wed', 'Fri @ 6:00 PM'],
        terminal: 'Pier 4, Cebu City',
        type: 'Large Ferry',
      ),
      _ScheduleData(
        id: 'f8',
        destination: 'Cebu → Surigao',
        travelTime: '8-9 hours (overnight)',
        returnTrip: 'Pier 4 to Surigao Port',
        departureTimes: ['Daily @ 8:00 PM'],
        terminal: 'Pier 4, Cebu City',
        type: 'RORO',
      ),
    ],
    'V-Hire': [
      _ScheduleData(
        id: 'v1',
        destination: 'Cebu City → Carcar',
        travelTime: '45 min - 1 hour',
        returnTrip: 'South Bus Terminal to Carcar',
        departureTimes: ['Every 15-20 mins, 5:00 AM - 8:00 PM'],
        terminal: 'South Bus Terminal',
        type: 'V-Hire',
      ),
      _ScheduleData(
        id: 'v2',
        destination: 'Cebu City → Naga',
        travelTime: '45 min - 1 hour',
        returnTrip: 'South Bus Terminal to Naga',
        departureTimes: ['Every 15-20 mins, 5:00 AM - 8:00 PM'],
        terminal: 'South Bus Terminal',
        type: 'V-Hire',
      ),
      _ScheduleData(
        id: 'v3',
        destination: 'Cebu City → Talisay',
        travelTime: '20-30 minutes',
        returnTrip: 'South Bus Terminal to Talisay',
        departureTimes: ['Every 10-15 mins, 5:00 AM - 9:00 PM'],
        terminal: 'South Bus Terminal',
        type: 'V-Hire',
      ),
      _ScheduleData(
        id: 'v4',
        destination: 'Cebu City → Minglanilla',
        travelTime: '30-40 minutes',
        returnTrip: 'South Bus Terminal to Minglanilla',
        departureTimes: ['Every 15-20 mins, 5:00 AM - 8:00 PM'],
        terminal: 'South Bus Terminal',
        type: 'V-Hire',
      ),
      _ScheduleData(
        id: 'v5',
        destination: 'Cebu City → Consolacion',
        travelTime: '20-30 minutes',
        returnTrip: 'North Bus Terminal to Consolacion',
        departureTimes: ['Every 10-15 mins, 5:00 AM - 9:00 PM'],
        terminal: 'North Bus Terminal',
        type: 'V-Hire',
      ),
      _ScheduleData(
        id: 'v6',
        destination: 'Cebu City → Liloan',
        travelTime: '30-40 minutes',
        returnTrip: 'North Bus Terminal to Liloan',
        departureTimes: ['Every 15-20 mins, 5:00 AM - 8:00 PM'],
        terminal: 'North Bus Terminal',
        type: 'V-Hire',
      ),
      _ScheduleData(
        id: 'v7',
        destination: 'Cebu City → Mandaue',
        travelTime: '15-25 minutes',
        returnTrip: 'Various terminals to Mandaue',
        departureTimes: ['Every 10 mins, 5:00 AM - 10:00 PM'],
        terminal: 'Various City Terminals',
        type: 'V-Hire',
      ),
      _ScheduleData(
        id: 'v8',
        destination: 'Cebu City → Lapu-Lapu',
        travelTime: '30-45 minutes',
        returnTrip: 'Via Mactan Bridge',
        departureTimes: ['Every 15-20 mins, 5:00 AM - 9:00 PM'],
        terminal: 'Various City Terminals',
        type: 'V-Hire',
      ),
    ],
  };

  List<_ScheduleData> get _currentSchedules =>
      _schedules[_selectedVehicle] ?? [];

  void _onScheduleSelected(String id) {
    HapticFeedback.lightImpact();
    setState(() {
      _selectedScheduleId = _selectedScheduleId == id ? null : id;
    });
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
                      'Schedules',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFFB8860B),
                      ),
                    ),
                    const Text(
                      ' V-hire / Ceres Bus / Ferry',
                      style: TextStyle(
                        fontSize: 12,
                        color: Color(0xFFB8860B),
                        height: 1.5,
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Vehicle Type Selector - Horizontal Scroll
                    SizedBox(
                      height: 42,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: _vehicleTypes.length,
                        separatorBuilder: (_, __) =>
                            const SizedBox(width: 8),
                        itemBuilder: (context, index) {
                          final vehicle = _vehicleTypes[index];
                          final isSelected = _selectedVehicle == vehicle;
                          return GestureDetector(
                            onTap: () => setState(() {
                              _selectedVehicle = vehicle;
                              _selectedScheduleId = null;
                            }),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 18, vertical: 10),
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? const Color(0xFFFFE57F)
                                    : Colors.white,
                                borderRadius: BorderRadius.circular(30),
                                border: Border.all(
                                  color: isSelected
                                      ? const Color(0xFFB8860B)
                                      : Colors.amber.shade200,
                                  width: isSelected ? 2 : 1,
                                ),
                              ),
                              child: Text(
                                vehicle,
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: isSelected
                                      ? FontWeight.bold
                                      : FontWeight.normal,
                                  color: isSelected
                                      ? const Color(0xFFB8860B)
                                      : Colors.black54,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 20),

                    // Schedule count
                    Text(
                      '${_currentSchedules.length} schedules available',
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black45,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Schedule Cards
                    ..._currentSchedules.map((schedule) {
                      final isSelected =
                          _selectedScheduleId == schedule.id;
                      return _ScheduleCard(
                        schedule: schedule,
                        isSelected: isSelected,
                        onTap: () => _onScheduleSelected(schedule.id),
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

      // FAB appears when schedule is selected
      floatingActionButton: AnimatedSlide(
        duration: const Duration(milliseconds: 300),
        offset: _selectedScheduleId != null
            ? Offset.zero
            : const Offset(0, 2),
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 300),
          opacity: _selectedScheduleId != null ? 1.0 : 0.0,
          child: FloatingActionButton.extended(
            onPressed: _selectedScheduleId != null
                ? () {
                    final selected = _currentSchedules.firstWhere(
                        (s) => s.id == _selectedScheduleId);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content:
                            Text('Selected: ${selected.destination}'),
                        backgroundColor: const Color(0xFF1E5CB3),
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        margin: const EdgeInsets.all(16),
                      ),
                    );
                  }
                : null,
            backgroundColor: const Color(0xFF1E5CB3),
            foregroundColor: Colors.white,
            elevation: 4,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30)),
            icon: const Icon(Icons.calendar_today_rounded),
            label: const Text(
              'View Schedule',
              style: TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 15),
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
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
          final isActive = _selectedIndex == index;
          return GestureDetector(
            onTap: () {
              if (index == _selectedIndex) return;
              Navigator.pushReplacementNamed(
                  context, navRoutes[index]);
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

// ─── Schedule Card Widget ─────────────────────────────────────────────────────

class _ScheduleCard extends StatelessWidget {
  final _ScheduleData schedule;
  final bool isSelected;
  final VoidCallback onTap;

  const _ScheduleCard({
    required this.schedule,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        margin: const EdgeInsets.only(bottom: 14),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF1E5CB3).withOpacity(0.06)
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
              color: isSelected
                  ? const Color(0xFF1E5CB3).withOpacity(0.12)
                  : Colors.black.withOpacity(0.04),
              blurRadius: isSelected ? 12 : 4,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Destination row
            Row(
              children: [
                Icon(
                  Icons.arrow_forward,
                  size: 18,
                  color: isSelected
                      ? const Color(0xFF1E5CB3)
                      : const Color(0xFFB8860B),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    schedule.destination,
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: isSelected
                          ? const Color(0xFF1E5CB3)
                          : Colors.black87,
                    ),
                  ),
                ),
                // Selected check
                AnimatedOpacity(
                  duration: const Duration(milliseconds: 200),
                  opacity: isSelected ? 1.0 : 0.0,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Color(0xFF1E5CB3),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.check,
                        size: 12, color: Colors.white),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            // Travel time
            Row(
              children: [
                const Icon(Icons.access_time_outlined,
                    size: 14, color: Colors.black45),
                const SizedBox(width: 6),
                Text(
                  'Travel time: ${schedule.travelTime}',
                  style: const TextStyle(
                      fontSize: 13, color: Colors.black54),
                ),
              ],
            ),

            const SizedBox(height: 4),

            // Return trip / terminal
            Row(
              children: [
                const Icon(Icons.location_on_outlined,
                    size: 14, color: Colors.black45),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    schedule.returnTrip,
                    style: const TextStyle(
                        fontSize: 13, color: Colors.black54),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 4),

            // Terminal
            Row(
              children: [
                const Icon(Icons.directions_bus_outlined,
                    size: 14, color: Colors.black45),
                const SizedBox(width: 6),
                Text(
                  'Terminal: ${schedule.terminal}',
                  style: const TextStyle(
                      fontSize: 12, color: Colors.black45),
                ),
                const Spacer(),
                // Type badge
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF9C4),
                    borderRadius: BorderRadius.circular(10),
                    border:
                        Border.all(color: Colors.amber.shade300),
                  ),
                  child: Text(
                    schedule.type,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFB8860B),
                    ),
                  ),
                ),
              ],
            ),

            Divider(color: Colors.amber.shade100, height: 24),

            // Departure Times
            const Text(
              'Departure Times',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),

            const SizedBox(height: 8),

            // Time chips - wrap
            Wrap(
              spacing: 8,
              runSpacing: 6,
              children: schedule.departureTimes.map((time) {
                return Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 5),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFF1E5CB3).withOpacity(0.08)
                        : Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isSelected
                          ? const Color(0xFF1E5CB3).withOpacity(0.3)
                          : Colors.grey.shade300,
                    ),
                  ),
                  child: Text(
                    time,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: isSelected
                          ? const Color(0xFF1E5CB3)
                          : Colors.black54,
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

class _ScheduleData {
  final String id;
  final String destination;
  final String travelTime;
  final String returnTrip;
  final List<String> departureTimes;
  final String terminal;
  final String type;

  const _ScheduleData({
    required this.id,
    required this.destination,
    required this.travelTime,
    required this.returnTrip,
    required this.departureTimes,
    required this.terminal,
    required this.type,
  });
}

class _NavItem {
  final IconData icon;
  const _NavItem({required this.icon});
}