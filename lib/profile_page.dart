import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'about_page.dart';
import 'offline_page.dart';
import 'fare_service.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  int _selectedIndex = 3;
  bool _notificationsEnabled = true;
  String _userName = '';
  String _userEmail = '';
  String _selectedPassengerType = 'Regular';

  final List<String> _passengerTypes = [
    'Regular',
    'Student',
    'PWD',
    'Senior Citizen',
  ];

  @override
  void initState() {
    super.initState();
    _loadUserInfo();
  }

  Future<void> _loadUserInfo() async {
    final user = FirebaseAuth.instance.currentUser;
    final prefs = await SharedPreferences.getInstance();
    if (!mounted) return;
    setState(() {
      if (user != null) {
        final displayName = user.displayName ?? '';
        _userName = displayName.isNotEmpty
            ? displayName.split(' ').first
            : prefs.getString('user_name') ?? 'User';
        _userEmail = user.email ?? '';
      } else {
        _userName = prefs.getString('user_name') ?? 'User';
      }
      _selectedPassengerType =
          prefs.getString('passenger_type') ?? 'Regular';
    });
  }

  /// Saves passenger type to SharedPreferences AND notifies FareService
  /// so all fare displays across the app update immediately.
  Future<void> _applyPassengerType(String type) async {
    setState(() => _selectedPassengerType = type);
    // FareService.setPassengerType persists and notifies listeners
    await FareService().setPassengerType(type);
  }

  void _showPassengerTypeDropdown() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => Column(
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
          const SizedBox(height: 16),
          const Text('Select Passenger Type',
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87)),
          const SizedBox(height: 8),
          ..._passengerTypes.map((type) {
            final isSelected = _selectedPassengerType == type;
            return ListTile(
              leading: Icon(
                type == 'Student'
                    ? Icons.school_outlined
                    : type == 'PWD'
                        ? Icons.accessible_outlined
                        : type == 'Senior Citizen'
                            ? Icons.elderly_outlined
                            : Icons.person_outline,
                color: isSelected
                    ? const Color(0xFFB8860B)
                    : Colors.black38,
              ),
              title: Text(type,
                  style: TextStyle(
                      fontWeight: isSelected
                          ? FontWeight.bold
                          : FontWeight.normal,
                      color: isSelected
                          ? const Color(0xFFB8860B)
                          : Colors.black87)),
              subtitle: Text(
                type != 'Regular'
                    ? '20% discount on all fares'
                    : 'Standard fare',
                style: const TextStyle(fontSize: 11),
              ),
              trailing: isSelected
                  ? const Icon(Icons.check, color: Color(0xFFB8860B))
                  : null,
              onTap: () async {
                Navigator.pop(context);
                await _applyPassengerType(type);
              },
            );
          }),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: const Color(0xFFFFFDE7),
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Log Out',
            style:
                TextStyle(fontWeight: FontWeight.bold, color: Colors.black87)),
        content: const Text('Are you sure you want to log out?',
            style: TextStyle(color: Colors.black54)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel',
                style: TextStyle(color: Colors.black45)),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(context);
              await FirebaseAuth.instance.signOut();
              if (mounted) {
                Navigator.pushNamedAndRemoveUntil(
                    context, '/login', (route) => false);
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.shade400,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20)),
            ),
            child: const Text('Log Out',
                style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasDiscount = FareService.hasDiscount(_selectedPassengerType);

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

                    const Text('Profile & Settings',
                        style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFB8860B))),

                    const SizedBox(height: 20),

                    // Avatar row — dynamic name, no hardcoded type
                    Row(
                      children: [
                        Container(
                          width: 56,
                          height: 56,
                          decoration: const BoxDecoration(
                            color: Color(0xFFB8860B),
                            shape: BoxShape.circle,
                          ),
                          child: Center(
                            child: Text(
                              _userName.isNotEmpty
                                  ? _userName[0].toUpperCase()
                                  : 'U',
                              style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white),
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(_userName,
                                  style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black87)),
                              if (_userEmail.isNotEmpty)
                                Text(_userEmail,
                                    style: const TextStyle(
                                        fontSize: 11,
                                        color: Colors.black45)),
                            ],
                          ),
                        ),
                        // Passenger badge only if not Regular
                        if (_selectedPassengerType != 'Regular')
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 4),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFE57F),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              _selectedPassengerType,
                              style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFFB8860B)),
                            ),
                          ),
                      ],
                    ),

                    // Active discount banner
                    if (hasDiscount)
                      Padding(
                        padding: const EdgeInsets.only(top: 12),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.green.shade50,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.green.shade200),
                          ),
                          child: Row(
                            children: [
                              Icon(Icons.discount_outlined,
                                  size: 16, color: Colors.green.shade600),
                              const SizedBox(width: 8),
                              Text(
                                '${FareService.discountLabel(_selectedPassengerType)} applied on all fares',
                                style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.green.shade700,
                                    fontWeight: FontWeight.w600),
                              ),
                            ],
                          ),
                        ),
                      ),

                    const SizedBox(height: 28),

                    // PREFERENCES
                    _sectionLabel('PREFERENCES'),
                    const SizedBox(height: 10),

                    _buildSettingsCard(children: [
                      // Passenger type — interactable dropdown
                      ListTile(
                        onTap: _showPassengerTypeDropdown,
                        leading: Container(
                          width: 38,
                          height: 38,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF9C4),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(Icons.person_outline,
                              color: Color(0xFFB8860B), size: 20),
                        ),
                        title: const Text('Passenger type',
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87)),
                        subtitle: Text(
                          '$_selectedPassengerType'
                          '${hasDiscount ? ' — 20% discount' : ' — Standard fare'}',
                          style: const TextStyle(
                              fontSize: 12, color: Colors.black45),
                        ),
                        trailing: const Icon(Icons.chevron_right,
                            color: Colors.black38, size: 20),
                      ),
                      _divider(),
                      _buildToggleTile(
                        icon: Icons.notifications_outlined,
                        title: 'Route notifications',
                        subtitle: 'Alerts for saved routes',
                        value: _notificationsEnabled,
                        onChanged: (val) =>
                            setState(() => _notificationsEnabled = val),
                      ),
                      _divider(),
                      _buildTile(
                        icon: Icons.language_outlined,
                        title: 'Language',
                        subtitle: 'English / Cebuano',
                        showArrow: true,
                        onTap: () {},
                      ),
                    ]),

                    const SizedBox(height: 24),

                    // APP
                    _sectionLabel('APP'),
                    const SizedBox(height: 10),

                    _buildSettingsCard(children: [
                      // Offline maps — active by default, taps to offline page
                      ListTile(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const OfflinePage()),
                        ),
                        leading: Container(
                          width: 38,
                          height: 38,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFF9C4),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Icon(Icons.download_done_outlined,
                              color: Color(0xFFB8860B), size: 20),
                        ),
                        title: const Text('Offline maps',
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87)),
                        subtitle: const Text('Access routes without Internet',
                            style: TextStyle(
                                fontSize: 12, color: Colors.black45)),
                        trailing: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.green.shade50,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text('ON',
                              style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green.shade700)),
                        ),
                      ),
                      _divider(),
                      _buildTile(
                        icon: Icons.directions_bus_outlined,
                        title: 'About Cebyahe',
                        subtitle: 'v1.0.0 - LTFRB compliant',
                        showArrow: true,
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const AboutPage()),
                        ),
                      ),
                    ]),

                    const SizedBox(height: 24),

                    // ACCOUNT
                    _sectionLabel('ACCOUNT'),
                    const SizedBox(height: 10),

                    _buildSettingsCard(children: [
                      ListTile(
                        onTap: _showLogoutDialog,
                        leading: Container(
                          width: 38,
                          height: 38,
                          decoration: BoxDecoration(
                            color: Colors.red.shade50,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Icon(Icons.logout,
                              color: Colors.red.shade400, size: 20),
                        ),
                        title: const Text('Log Out',
                            style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.red)),
                        subtitle: const Text('Sign out of your account',
                            style: TextStyle(
                                fontSize: 12, color: Colors.black45)),
                      ),
                    ]),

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

  Widget _sectionLabel(String text) => Text(text,
      style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.bold,
          color: Color(0xFF1E5CB3),
          letterSpacing: 1.2));

  Widget _buildSettingsCard({required List<Widget> children}) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.amber.shade100),
        boxShadow: [
          BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2))
        ],
      ),
      child: Column(children: children),
    );
  }

  Widget _buildTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool showArrow,
    required VoidCallback onTap,
  }) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: const Color(0xFFFFF9C4),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: const Color(0xFFB8860B), size: 20),
      ),
      title: Text(title,
          style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.black87)),
      subtitle: Text(subtitle,
          style: const TextStyle(fontSize: 12, color: Colors.black45)),
      trailing: showArrow
          ? const Icon(Icons.chevron_right, color: Colors.black38, size: 20)
          : null,
    );
  }

  Widget _buildToggleTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required Function(bool) onChanged,
  }) {
    return ListTile(
      leading: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: const Color(0xFFFFF9C4),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: const Color(0xFFB8860B), size: 20),
      ),
      title: Text(title,
          style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: Colors.black87)),
      subtitle: Text(subtitle,
          style: const TextStyle(fontSize: 12, color: Colors.black45)),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeColor: const Color(0xFFB8860B),
        activeTrackColor: const Color(0xFFFFE57F),
      ),
    );
  }

  Widget _divider() => Divider(
      height: 1, indent: 16, endIndent: 16, color: Colors.amber.shade100);

  Widget _buildBottomNavBar(BuildContext context) {
    final items = [
      _NavItem(icon: Icons.home_rounded, label: 'Home'),
      _NavItem(icon: Icons.search_rounded, label: 'Search'),
      _NavItem(icon: Icons.credit_card_rounded, label: 'Schedule'),
      _NavItem(icon: Icons.person_rounded, label: 'Profile'),
    ];

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFFFDE7),
        border:
            Border(top: BorderSide(color: Colors.amber.shade200, width: 1)),
      ),
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (index) {
          final isActive = _selectedIndex == index;
          return GestureDetector(
            onTap: () {
              if (index == 0)
                Navigator.pushReplacementNamed(context, '/home');
              if (index == 1)
                Navigator.pushReplacementNamed(context, '/search');
              if (index == 2)
                Navigator.pushReplacementNamed(context, '/schedule');
              if (index == 3) return; // already here
            },
            child: Icon(items[index].icon,
                size: 28,
                color:
                    isActive ? const Color(0xFFB8860B) : Colors.black38),
          );
        }),
      ),
    );
  }
}

class _NavItem {
  final IconData icon;
  final String label;
  const _NavItem({required this.icon, required this.label});
}