import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Global fare calculation service.
/// Reads passenger type from SharedPreferences and applies the correct discount.
///
/// Usage:
///   // Sync (pass passengerType explicitly):
///   FareService.computeFare(vehicleType: 'Jeepney', baseFare: 13, distanceKm: 5, passengerType: 'Student');
///
///   // Async (reads SharedPreferences):
///   final fare = await FareService.computeFareAsync(vehicleType: 'Ceres Bus', baseFare: 13, distanceKm: 40);
class FareService extends ChangeNotifier {
  // Singleton
  static final FareService _instance = FareService._internal();
  factory FareService() => _instance;
  FareService._internal();

  String _passengerType = 'Regular';
  String get passengerType => _passengerType;

  // ── Discount rates ────────────────────────────────────────────────────────
  static const Map<String, double> _discountRates = {
    'Regular': 0.0,
    'Student': 0.20,
    'PWD': 0.20,
    'Senior Citizen': 0.20,
  };

  // ── Per-km rates by vehicle type (LTFRB) ─────────────────────────────────
  static const Map<String, double> _kmRates = {
    'Ceres Bus': 2.20,
    'V-Hire': 1.50,
    'Modern Jeepney': 1.80,
    'Jeepney': 1.60,   // traditional jeepney — slightly lower than modern
  };

  static const double _modernJeepneyBase = 14.00;
  static const double _traditionalJeepneyBase = 13.00;

  /// Load passenger type from SharedPreferences on app start.
  Future<void> init() async {
    final prefs = await SharedPreferences.getInstance();
    _passengerType = prefs.getString('passenger_type') ?? 'Regular';
    notifyListeners();
  }

  /// Update passenger type and persist immediately.
  Future<void> setPassengerType(String type) async {
    if (_passengerType == type) return;
    _passengerType = type;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('passenger_type', type);
    notifyListeners(); // triggers rebuilds in consumers
  }

  // ── Static computation helpers ────────────────────────────────────────────

  /// Synchronous fare computation. Pass [passengerType] explicitly.
  static double computeFare({
    required String vehicleType,
    required double baseFare,
    required double distanceKm,
    String passengerType = 'Regular',
  }) {
    final rate = _kmRates[vehicleType] ?? 1.80;

    // Use correct base fare per vehicle type
    double base = baseFare;
    if (vehicleType == 'Modern Jeepney') base = _modernJeepneyBase;
    if (vehicleType == 'Jeepney') base = _traditionalJeepneyBase;

    double fare = base;
    if (distanceKm > 4) {
      fare += (distanceKm - 4) * rate;
    }

    final discount = _discountRates[passengerType] ?? 0.0;
    return fare * (1.0 - discount);
  }

  /// Async fare computation — reads passenger type from SharedPreferences.
  static Future<double> computeFareAsync({
    required String vehicleType,
    required double baseFare,
    required double distanceKm,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final passengerType = prefs.getString('passenger_type') ?? 'Regular';
    return computeFare(
      vehicleType: vehicleType,
      baseFare: baseFare,
      distanceKm: distanceKm,
      passengerType: passengerType,
    );
  }

  /// Human-readable discount label e.g. "20% off".
  static String discountLabel(String passengerType) {
    final rate = _discountRates[passengerType] ?? 0.0;
    if (rate == 0.0) return '';
    return '${(rate * 100).toInt()}% off';
  }

  static bool hasDiscount(String passengerType) =>
      (_discountRates[passengerType] ?? 0.0) > 0;

  /// Reads and returns the current passenger type from SharedPreferences.
  static Future<String> getPassengerType() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('passenger_type') ?? 'Regular';
  }
}