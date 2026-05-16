import 'package:flutter/material.dart';

class RouteStop {
  final String name;
  final double lat;
  final double lng;
  final String? description;
  final String? imageUrl;

  const RouteStop({
    required this.name,
    required this.lat,
    required this.lng,
    this.description,
    this.imageUrl,
  });
}

class CebuRoute {
  final String code;
  final String title;
  final String vehicleType;
  final double baseFare;
  final double distanceKm;
  final double estimatedMinutes;
  final List<RouteStop> stops;
  final List<String> touristHighlights;
  final String description;
  final Color vehicleColor;

  const CebuRoute({
    required this.code,
    required this.title,
    required this.vehicleType,
    required this.baseFare,
    required this.distanceKm,
    required this.estimatedMinutes,
    required this.stops,
    required this.touristHighlights,
    required this.description,
    required this.vehicleColor,
  });

  String get origin => stops.first.name;
  String get destination => stops.last.name;
  String get stopsString => stops.map((s) => s.name).join(' → ');
  String get durationLabel {
    if (estimatedMinutes < 60) return '${estimatedMinutes.toInt()} min';
    final h = (estimatedMinutes / 60).floor();
    final m = (estimatedMinutes % 60).toInt();
    return m == 0 ? '${h}h' : '${h}h ${m}m';
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// REAL GPS REFERENCE POINTS (verified against Google Maps / OSM)
//
//  Colon St (center)          10.2935, 123.9017
//  Carbon Market              10.2909, 123.8998
//  Fuente Osmeña Circle       10.3113, 123.8927
//  Jones Ave / Osmena Blvd    10.2990, 123.8942
//  Mabolo (Gorordo Ave)       10.3268, 123.9068
//  SM City Cebu               10.3317, 123.9126
//  Ayala Center Cebu          10.3181, 123.9053
//  IT Park (Cebu Cyberzone)   10.3342, 123.9053
//  Lahug / Camp Lapulapu      10.3432, 123.8960
//  JY Square Mall (Lahug)     10.3405, 123.8997
//  UP Cebu (Lahug)            10.3380, 123.8980
//  Cebu Capitol               10.3227, 123.8939
//  Talamban                   10.3638, 123.9105
//  Pit-os                     10.3751, 123.9133
//  Parkmall (Mandaue)         10.3436, 123.9285
//  Mandaue City Hall          10.3236, 123.9217
//  Mactan Bridge 1            10.3157, 123.9409
//  Pusok / Lapu-Lapu pier     10.3127, 123.9487
//  Lapu-Lapu Shrine           10.3080, 123.9506
//  Urgello St / SWU           10.2981, 123.8980
//  L. Kilat St                10.2979, 123.9003
//  Guadalupe Church           10.2995, 123.8840
//  Labangon Church            10.2909, 123.8832
//  Banawa (Guadalupe area)    10.3040, 123.8793
//  Basak (San Nicolas)        10.2795, 123.8892
//  Pardo Church               10.2680, 123.8797
//  Bulacao                    10.2581, 123.8618
//  Talisay City Hall          10.2444, 123.8486
//  North Bus Terminal         10.3507, 123.9133
//  South Bus Terminal         10.2882, 123.8769
//  Cebu City Hall             10.2921, 123.9001
//  Basilica del Sto. Nino     10.2933, 123.9016
//  USJR Main                  10.2940, 123.8962
//  USC Main                   10.2988, 123.8954
//  Colonnade Mall             10.2985, 123.8944
//  Sto. Rosario Church        10.2998, 123.8936
//  Cebu Normal Univ (CNU)     10.3052, 123.8910
//  Abellana Sports Complex    10.3069, 123.8920
//  Robinsons Fuente           10.3097, 123.8922
//  Crown Regency Hotel        10.3109, 123.8928
//  Escario St / Cebu Doctors  10.3154, 123.8940
//  Gorordo Ave / Mabolo       10.3278, 123.9053
//  Hipodromo (MJ Cuenco)      10.3178, 123.9007
//  Carreta Cemetery           10.3148, 123.8980
//  NSO / CITU (V. Gullas)     10.3014, 123.8966
//  Pelaez St / Colonnade      10.2985, 123.8944
//  Legaspi St                 10.2974, 123.8961
//  T. Padilla Extension       10.3398, 123.9120
//  Subangdaku, Mandaue        10.3201, 123.9167
//  Tipolo, Mandaue            10.3286, 123.9178
//  Cabancalan, Mandaue        10.3521, 123.9210
//  Mantuyong, Mandaue         10.3466, 123.9247
//  Basak, Mandaue (Mactan)    10.3398, 123.9302
//  Cordova                    10.2534, 123.9567
//  Opon Public Market         10.3069, 123.9505
// ─────────────────────────────────────────────────────────────────────────────

final List<CebuRoute> cebuRoutes = [

  // ── ROUTE 01C: Private → Colon via Urgello ───────────────────────────────
  // Source: cebujeepneys.weebly.com/01c.html
  // Actual road: Urgello St → L. Kilat → Colon St (straight south run)
  CebuRoute(
    code: '01C',
    title: 'Private to Colon',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 3.2,
    estimatedMinutes: 18,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Inner-city route along Urgello St and L. Kilat St connecting the Private area to historic Colon Street.',
    touristHighlights: ['Colon Street (oldest in PH)', 'Carbon Market', 'Sacred Heart Hospital'],
    stops: const [
      RouteStop(name: 'Private (SWU area)', lat: 10.2981, lng: 123.8980,
          description: 'South Western University terminus'),
      RouteStop(name: 'Sacred Heart Hospital', lat: 10.2972, lng: 123.8993),
      RouteStop(name: 'E-Mall / Urgello', lat: 10.2971, lng: 123.9001),
      RouteStop(name: 'L. Kilat St', lat: 10.2979, lng: 123.9003),
      RouteStop(name: 'Metro Gaisano Colon', lat: 10.2951, lng: 123.9010),
      RouteStop(name: 'Colon St', lat: 10.2935, lng: 123.9017,
          description: 'Oldest street in the Philippines'),
    ],
  ),

  // ── ROUTE 01K: Urgello → Parkmall via SM ─────────────────────────────────
  // Source: cebujeepneys.weebly.com/01k.html
  // Road: Urgello → Colon → Colonnade → NSO → Gaisano Main → SM → North Terminal → Parkmall
  CebuRoute(
    code: '01K',
    title: 'Urgello to Parkmall',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 7.2,
    estimatedMinutes: 35,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Long north-bound route from Urgello through Colon, SM City to Parkmall in Mandaue.',
    touristHighlights: ['Colon Street', 'SM City Cebu', 'Parkmall'],
    stops: const [
      RouteStop(name: 'Urgello / SWU', lat: 10.2981, lng: 123.8980),
      RouteStop(name: 'E-Mall / L. Kilat', lat: 10.2971, lng: 123.9001),
      RouteStop(name: 'Colon St', lat: 10.2935, lng: 123.9017),
      RouteStop(name: 'Colonnade / Pelaez', lat: 10.2985, lng: 123.8944),
      RouteStop(name: 'MJ Cuenco Ave / NSO', lat: 10.3014, lng: 123.8966),
      RouteStop(name: 'V. Gullas / CITU', lat: 10.3020, lng: 123.8972),
      RouteStop(name: 'Gaisano Country Mall', lat: 10.3180, lng: 123.9030),
      RouteStop(name: 'SM City Cebu', lat: 10.3317, lng: 123.9126),
      RouteStop(name: 'North Bus Terminal', lat: 10.3507, lng: 123.9133),
      RouteStop(name: 'Parkmall PUJ Terminal', lat: 10.3436, lng: 123.9285),
    ],
  ),

  // ── ROUTE 02B: South Bus Terminal → Colon ────────────────────────────────
  CebuRoute(
    code: '02B',
    title: 'South Bus Terminal to Colon',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 4.8,
    estimatedMinutes: 25,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Connects the South Bus Terminal to downtown Colon Street passing Labangon and Guadalupe.',
    touristHighlights: ['South Bus Terminal', 'Guadalupe Church', 'Colon Street'],
    stops: const [
      RouteStop(name: 'South Bus Terminal', lat: 10.2882, lng: 123.8769),
      RouteStop(name: 'Labangon', lat: 10.2909, lng: 123.8832),
      RouteStop(name: 'Guadalupe (Leon Kilat)', lat: 10.2995, lng: 123.8840),
      RouteStop(name: 'Urgello', lat: 10.2981, lng: 123.8980),
      RouteStop(name: 'L. Kilat St', lat: 10.2979, lng: 123.9003),
      RouteStop(name: 'Colon St', lat: 10.2935, lng: 123.9017),
    ],
  ),

  // ── ROUTE 03A: Mabolo → Carbon via Fuente ────────────────────────────────
  // Source: cebujeepneys.weebly.com/03a.html
  // Road: Gorordo Ave → Mango Ave → Fuente → Jones Ave → Colon → Carbon
  CebuRoute(
    code: '03A',
    title: 'Mabolo to Carbon',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 5.0,
    estimatedMinutes: 25,
    vehicleColor: const Color(0xFFB8860B),
    description: 'From Mabolo via Gorordo Ave, Mango Ave, Fuente Osmeña, Jones Ave to Carbon.',
    touristHighlights: ['Ayala Center Cebu', 'Fuente Osmeña Circle', 'Carbon Market'],
    stops: const [
      RouteStop(name: 'Mabolo (Gorordo Ave)', lat: 10.3268, lng: 123.9068),
      RouteStop(name: 'Hipodromo / MJ Cuenco', lat: 10.3178, lng: 123.9007),
      RouteStop(name: 'Mango Ave', lat: 10.3097, lng: 123.8952),
      RouteStop(name: 'Fuente Osmeña Circle', lat: 10.3113, lng: 123.8927),
      RouteStop(name: 'Robinsons Fuente', lat: 10.3097, lng: 123.8922),
      RouteStop(name: 'Jones Ave', lat: 10.2990, lng: 123.8942),
      RouteStop(name: 'Colon St', lat: 10.2935, lng: 123.9017),
      RouteStop(name: 'Carbon Market', lat: 10.2909, lng: 123.8998),
    ],
  ),

  // ── ROUTE 03B: Mabolo → Carbon via Jones Ave ─────────────────────────────
  // Source: cebujeepneys.weebly.com/03b.html
  // Road: Sindulan/Mabolo → Carwash → MJ Cuenco → Mango → Fuente → Jones → Colon → Carbon
  CebuRoute(
    code: '03B',
    title: 'Mabolo to Carbon via Jones',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 5.2,
    estimatedMinutes: 27,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Sindulan/Mabolo → Carwash → MJ Cuenco Ave → Hipodromo → Carreta Cemetery → Mango Ave → Fuente → Jones Ave → Osmena Blvd → Colon → Carbon.',
    touristHighlights: ['Mango Square', 'Fuente Osmeña Circle', 'Carbon Market'],
    stops: const [
      RouteStop(name: 'Sindulan / Mabolo', lat: 10.3250, lng: 123.9050),
      RouteStop(name: 'Carwash Area', lat: 10.3220, lng: 123.9030),
      RouteStop(name: 'MJ Cuenco Ave / Hipodromo', lat: 10.3178, lng: 123.9007),
      RouteStop(name: 'Carreta Cemetery', lat: 10.3148, lng: 123.8980),
      RouteStop(name: 'Maxilom Ave / Mango Ave', lat: 10.3097, lng: 123.8952),
      RouteStop(name: 'Fuente Osmeña Circle', lat: 10.3113, lng: 123.8927),
      RouteStop(name: 'Crown Regency / Jones Ave', lat: 10.3109, lng: 123.8928),
      RouteStop(name: 'Osmena Blvd / Abellana', lat: 10.3052, lng: 123.8910),
      RouteStop(name: 'CNU / SSS', lat: 10.3052, lng: 123.8910),
      RouteStop(name: 'GV Tower / Colon', lat: 10.2985, lng: 123.8944),
      RouteStop(name: 'Metro Colon', lat: 10.2951, lng: 123.9010),
      RouteStop(name: 'Carbon Market', lat: 10.2909, lng: 123.8998),
    ],
  ),

  // ── ROUTE 03L: Mabolo → Carbon via Lahug ─────────────────────────────────
  CebuRoute(
    code: '03L',
    title: 'Mabolo to Carbon via Lahug',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 5.5,
    estimatedMinutes: 28,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Mabolo via Lahug, Fuente Osmeña, Jones Ave to Carbon.',
    touristHighlights: ['IT Park', 'Fuente Osmeña', 'Carbon Market'],
    stops: const [
      RouteStop(name: 'Mabolo (Gorordo Ave)', lat: 10.3268, lng: 123.9068),
      RouteStop(name: 'Lahug / Gorordo', lat: 10.3380, lng: 123.8980),
      RouteStop(name: 'Escario St', lat: 10.3154, lng: 123.8940),
      RouteStop(name: 'Fuente Osmeña Circle', lat: 10.3113, lng: 123.8927),
      RouteStop(name: 'Jones Ave', lat: 10.2990, lng: 123.8942),
      RouteStop(name: 'Colon St', lat: 10.2935, lng: 123.9017),
      RouteStop(name: 'Carbon Market', lat: 10.2909, lng: 123.8998),
    ],
  ),

  // ── ROUTE 03Q: Ayala → SM via IT Park ────────────────────────────────────
  CebuRoute(
    code: '03Q',
    title: 'Ayala to SM',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 3.2,
    estimatedMinutes: 18,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Short loop connecting Ayala Center to SM City via Mabolo and IT Park.',
    touristHighlights: ['Ayala Center Cebu', 'IT Park', 'SM City Cebu'],
    stops: const [
      RouteStop(name: 'Ayala Center Cebu', lat: 10.3181, lng: 123.9053),
      RouteStop(name: 'Mabolo (Gorordo Ave)', lat: 10.3268, lng: 123.9068),
      RouteStop(name: 'IT Park / Cyberzone', lat: 10.3342, lng: 123.9053),
      RouteStop(name: 'SM City Cebu', lat: 10.3317, lng: 123.9126),
    ],
  ),

  // ── ROUTE 04B: Lahug (Camp Lapulapu) → Carbon ────────────────────────────
  // Source: cebujeepneys.weebly.com/04b.html
  // Road: Camp Lapulapu → Salinas Dr → JY Square → UP → Escario → Capitol → Osmena Blvd → Fuente → Jones → Colon → Carbon
  CebuRoute(
    code: '04B',
    title: 'Lahug to Carbon',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 6.0,
    estimatedMinutes: 30,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Camp Lapulapu → Salinas Dr → JY Square Mall → UP Cebu → Escario St → Cebu Capitol → Osmena Blvd → Fuente → Jones Ave → Colon → Carbon.',
    touristHighlights: ['JY Square Mall', 'Cebu Provincial Capitol', 'Fuente Osmeña Circle'],
    stops: const [
      RouteStop(name: 'Camp Lapulapu (Lahug)', lat: 10.3432, lng: 123.8960,
          description: 'Terminus at Camp Lapulapu'),
      RouteStop(name: 'Salinas Drive', lat: 10.3405, lng: 123.8997),
      RouteStop(name: 'JY Square Mall', lat: 10.3405, lng: 123.8997),
      RouteStop(name: 'UP Cebu / Harolds Hotel', lat: 10.3380, lng: 123.8980),
      RouteStop(name: 'Escario St / Cebu Doctors', lat: 10.3154, lng: 123.8940),
      RouteStop(name: 'Cebu Provincial Capitol', lat: 10.3227, lng: 123.8939),
      RouteStop(name: 'Osmena Blvd / CNU', lat: 10.3052, lng: 123.8910),
      RouteStop(name: 'Fuente Osmeña Circle', lat: 10.3113, lng: 123.8927),
      RouteStop(name: 'Crown Regency / Jones Ave', lat: 10.3109, lng: 123.8928),
      RouteStop(name: 'SSS / Metro Colon', lat: 10.2985, lng: 123.8944),
      RouteStop(name: 'Colon St', lat: 10.2935, lng: 123.9017),
      RouteStop(name: 'Carbon Market', lat: 10.2909, lng: 123.8998),
    ],
  ),

  // ── ROUTE 04H: Plaza Housing → Carbon ────────────────────────────────────
  CebuRoute(
    code: '04H',
    title: 'Plaza Housing to Carbon',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 7.0,
    estimatedMinutes: 35,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Plaza Housing → Lahug → Capitol → Fuente Osmeña → Jones → Colon → Carbon.',
    touristHighlights: ['Cebu Capitol', 'Fuente Osmeña', 'Carbon Market'],
    stops: const [
      RouteStop(name: 'Plaza Housing', lat: 10.3530, lng: 123.8930),
      RouteStop(name: 'JY Square / Lahug', lat: 10.3405, lng: 123.8997),
      RouteStop(name: 'UP Cebu', lat: 10.3380, lng: 123.8980),
      RouteStop(name: 'Escario St / Capitol', lat: 10.3227, lng: 123.8939),
      RouteStop(name: 'Osmena Blvd / Fuente', lat: 10.3113, lng: 123.8927),
      RouteStop(name: 'Jones Ave', lat: 10.2990, lng: 123.8942),
      RouteStop(name: 'Colon St', lat: 10.2935, lng: 123.9017),
      RouteStop(name: 'Carbon Market', lat: 10.2909, lng: 123.8998),
    ],
  ),

  // ── ROUTE 04I: Plaza Housing → Carbon via Busay ──────────────────────────
  CebuRoute(
    code: '04I',
    title: 'Plaza Housing to Carbon via Busay',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 7.5,
    estimatedMinutes: 38,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Plaza Housing → Busay Rd → Lahug → Fuente Osmeña → Carbon.',
    touristHighlights: ['Busay Hills', 'Lahug Area', 'Fuente Osmeña'],
    stops: const [
      RouteStop(name: 'Plaza Housing', lat: 10.3530, lng: 123.8930),
      RouteStop(name: 'Busay Rd', lat: 10.3600, lng: 123.8850),
      RouteStop(name: 'Lahug / Gorordo', lat: 10.3380, lng: 123.8980),
      RouteStop(name: 'Escario / Capitol', lat: 10.3227, lng: 123.8939),
      RouteStop(name: 'Fuente Osmeña Circle', lat: 10.3113, lng: 123.8927),
      RouteStop(name: 'Jones Ave', lat: 10.2990, lng: 123.8942),
      RouteStop(name: 'Carbon Market', lat: 10.2909, lng: 123.8998),
    ],
  ),

  // ── ROUTE 04L: Lahug → Ayala ──────────────────────────────────────────────
  CebuRoute(
    code: '04L',
    title: 'Lahug to Ayala',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 4.0,
    estimatedMinutes: 20,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Camp Lapulapu/Lahug → IT Park → Mabolo → Ayala Center.',
    touristHighlights: ['IT Park Cebu', 'Mabolo Church', 'Ayala Center'],
    stops: const [
      RouteStop(name: 'Camp Lapulapu / Lahug', lat: 10.3432, lng: 123.8960),
      RouteStop(name: 'Salinas Drive', lat: 10.3405, lng: 123.8997),
      RouteStop(name: 'IT Park / Cyberzone', lat: 10.3342, lng: 123.9053),
      RouteStop(name: 'Mabolo (Gorordo Ave)', lat: 10.3268, lng: 123.9068),
      RouteStop(name: 'Ayala Center Cebu', lat: 10.3181, lng: 123.9053),
    ],
  ),

  // ── ROUTE 04M: Lahug → Ayala via Escario ─────────────────────────────────
  CebuRoute(
    code: '04M',
    title: 'Lahug to Ayala via Escario',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 4.2,
    estimatedMinutes: 22,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Lahug → Escario St → Capitol Site → Ayala Center.',
    touristHighlights: ['Capitol Site', 'Escario Street', 'Ayala Center'],
    stops: const [
      RouteStop(name: 'Camp Lapulapu / Lahug', lat: 10.3432, lng: 123.8960),
      RouteStop(name: 'Escario St / Cebu Doctors', lat: 10.3154, lng: 123.8940),
      RouteStop(name: 'Capitol Site', lat: 10.3227, lng: 123.8939),
      RouteStop(name: 'Ayala Center Cebu', lat: 10.3181, lng: 123.9053),
    ],
  ),

  // ── ROUTE 06B: Guadalupe → Carbon via Jakosalem ──────────────────────────
  CebuRoute(
    code: '06B',
    title: 'Guadalupe to Carbon',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 5.0,
    estimatedMinutes: 25,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Guadalupe → Leon Kilat / Jakosalem → Colon → Carbon.',
    touristHighlights: ['Guadalupe Church', 'Jakosalem Street', 'Carbon Market'],
    stops: const [
      RouteStop(name: 'Guadalupe (Leon Kilat)', lat: 10.2995, lng: 123.8840),
      RouteStop(name: 'Jakosalem St', lat: 10.2979, lng: 123.8958),
      RouteStop(name: 'Leon Kilat / Osmena', lat: 10.2979, lng: 123.9003),
      RouteStop(name: 'Colon St', lat: 10.2935, lng: 123.9017),
      RouteStop(name: 'Carbon Market', lat: 10.2909, lng: 123.8998),
    ],
  ),

  // ── ROUTE 06C: Guadalupe → Carbon via Urgello ────────────────────────────
  CebuRoute(
    code: '06C',
    title: 'Guadalupe to Carbon via Urgello',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 5.2,
    estimatedMinutes: 26,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Guadalupe → Urgello St → L. Kilat → Colon → Carbon.',
    touristHighlights: ['Guadalupe', 'SWU / Urgello', 'Carbon Market'],
    stops: const [
      RouteStop(name: 'Guadalupe (Leon Kilat)', lat: 10.2995, lng: 123.8840),
      RouteStop(name: 'Urgello / SWU', lat: 10.2981, lng: 123.8980),
      RouteStop(name: 'L. Kilat St', lat: 10.2979, lng: 123.9003),
      RouteStop(name: 'Colon St', lat: 10.2935, lng: 123.9017),
      RouteStop(name: 'Carbon Market', lat: 10.2909, lng: 123.8998),
    ],
  ),

  // ── ROUTE 06G: Guadalupe → Tabo-an ───────────────────────────────────────
  CebuRoute(
    code: '06G',
    title: 'Guadalupe to Tabo-an',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 4.2,
    estimatedMinutes: 22,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Guadalupe → Colon → Jones Ave → Tabo-an Market.',
    touristHighlights: ['Guadalupe', 'Jones Avenue', 'Tabo-an Market'],
    stops: const [
      RouteStop(name: 'Guadalupe (Leon Kilat)', lat: 10.2995, lng: 123.8840),
      RouteStop(name: 'Colon St', lat: 10.2935, lng: 123.9017),
      RouteStop(name: 'Jones Ave', lat: 10.2990, lng: 123.8942),
      RouteStop(name: 'Tabo-an Market', lat: 10.3020, lng: 123.8878),
    ],
  ),

  // ── ROUTE 06H: Guadalupe → SM ────────────────────────────────────────────
  CebuRoute(
    code: '06H',
    title: 'Guadalupe to SM',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 5.8,
    estimatedMinutes: 28,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Guadalupe → Fuente Osmeña → Ayala Center → SM City.',
    touristHighlights: ['Fuente Osmeña Circle', 'Ayala Center', 'SM City Cebu'],
    stops: const [
      RouteStop(name: 'Guadalupe (Leon Kilat)', lat: 10.2995, lng: 123.8840),
      RouteStop(name: 'Fuente Osmeña Circle', lat: 10.3113, lng: 123.8927),
      RouteStop(name: 'Ayala Center Cebu', lat: 10.3181, lng: 123.9053),
      RouteStop(name: 'Mabolo (Gorordo)', lat: 10.3268, lng: 123.9068),
      RouteStop(name: 'SM City Cebu', lat: 10.3317, lng: 123.9126),
    ],
  ),

  // ── ROUTE 07B: Banawa → Carbon ───────────────────────────────────────────
  CebuRoute(
    code: '07B',
    title: 'Banawa to Carbon',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 6.2,
    estimatedMinutes: 32,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Banawa → Guadalupe → Leon Kilat → Colon → Carbon.',
    touristHighlights: ['Banawa', 'Guadalupe Church', 'Carbon Market'],
    stops: const [
      RouteStop(name: 'Banawa', lat: 10.3040, lng: 123.8793),
      RouteStop(name: 'Guadalupe (Leon Kilat)', lat: 10.2995, lng: 123.8840),
      RouteStop(name: 'Leon Kilat / Jakosalem', lat: 10.2979, lng: 123.8958),
      RouteStop(name: 'Colon St', lat: 10.2935, lng: 123.9017),
      RouteStop(name: 'Carbon Market', lat: 10.2909, lng: 123.8998),
    ],
  ),

  // ── ROUTE 08F: Alumnos → SM ───────────────────────────────────────────────
  CebuRoute(
    code: '08F',
    title: 'Alumnos to SM',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 4.2,
    estimatedMinutes: 22,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Alumnos (Tabada St) → Fuente Osmeña → Ayala → SM City.',
    touristHighlights: ['Fuente Osmeña', 'Ayala Center', 'SM City Cebu'],
    stops: const [
      RouteStop(name: 'Alumnos / Tabada St', lat: 10.3065, lng: 123.8870),
      RouteStop(name: 'Fuente Osmeña Circle', lat: 10.3113, lng: 123.8927),
      RouteStop(name: 'Ayala Center Cebu', lat: 10.3181, lng: 123.9053),
      RouteStop(name: 'Mabolo (Gorordo)', lat: 10.3268, lng: 123.9068),
      RouteStop(name: 'SM City Cebu', lat: 10.3317, lng: 123.9126),
    ],
  ),

  // ── ROUTE 09C: Basak (San Nicolas) → Colon ───────────────────────────────
  CebuRoute(
    code: '09C',
    title: 'Basak to Colon',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 5.5,
    estimatedMinutes: 28,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Basak San Nicolas → Pardo → Leon Kilat → Jakosalem → Colon.',
    touristHighlights: ['Pardo Church', 'Jakosalem St', 'Colon Street'],
    stops: const [
      RouteStop(name: 'Basak San Nicolas', lat: 10.2795, lng: 123.8892),
      RouteStop(name: 'Pardo Church', lat: 10.2680, lng: 123.8797),
      RouteStop(name: 'Tabunok Area', lat: 10.2820, lng: 123.8860),
      RouteStop(name: 'Leon Kilat St', lat: 10.2979, lng: 123.9003),
      RouteStop(name: 'Jakosalem St', lat: 10.2979, lng: 123.8958),
      RouteStop(name: 'Colon St', lat: 10.2935, lng: 123.9017),
    ],
  ),

  // ── ROUTE 09F: Basak → Ibabao ────────────────────────────────────────────
  CebuRoute(
    code: '09F',
    title: 'Basak to Ibabao',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 4.0,
    estimatedMinutes: 20,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Basak → Pardo → Colon → Jones → Ibabao (North Reclamation).',
    touristHighlights: ['Pardo', 'Jones Avenue', 'North Reclamation Area'],
    stops: const [
      RouteStop(name: 'Basak San Nicolas', lat: 10.2795, lng: 123.8892),
      RouteStop(name: 'Pardo Church', lat: 10.2680, lng: 123.8797),
      RouteStop(name: 'Colon St', lat: 10.2935, lng: 123.9017),
      RouteStop(name: 'Jones Ave', lat: 10.2990, lng: 123.8942),
      RouteStop(name: 'Ibabao / North Reclamation', lat: 10.3043, lng: 123.9043),
    ],
  ),

  // ── ROUTE 09G: Basak → Colon via Guadalupe ───────────────────────────────
  CebuRoute(
    code: '09G',
    title: 'Basak to Colon via Guadalupe',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 5.8,
    estimatedMinutes: 29,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Basak → Labangon → Guadalupe → Colon.',
    touristHighlights: ['Labangon', 'Guadalupe Church', 'Colon Street'],
    stops: const [
      RouteStop(name: 'Basak San Nicolas', lat: 10.2795, lng: 123.8892),
      RouteStop(name: 'Labangon Church', lat: 10.2909, lng: 123.8832),
      RouteStop(name: 'Guadalupe (Leon Kilat)', lat: 10.2995, lng: 123.8840),
      RouteStop(name: 'Colon St', lat: 10.2935, lng: 123.9017),
    ],
  ),

  // ── ROUTE 10F: Bulacao → Colon ───────────────────────────────────────────
  CebuRoute(
    code: '10F',
    title: 'Bulacao to Colon',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 7.5,
    estimatedMinutes: 38,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Bulacao → Tabunok → Naga junction → Leon Kilat → Colon.',
    touristHighlights: ['Bulacao Market', 'Tabunok', 'Colon Street'],
    stops: const [
      RouteStop(name: 'Bulacao', lat: 10.2581, lng: 123.8618),
      RouteStop(name: 'Tabunok', lat: 10.2820, lng: 123.8860),
      RouteStop(name: 'Naga Junction', lat: 10.2740, lng: 123.8780),
      RouteStop(name: 'Leon Kilat St', lat: 10.2979, lng: 123.9003),
      RouteStop(name: 'Jakosalem / L. Kilat', lat: 10.2979, lng: 123.8958),
      RouteStop(name: 'Colon St', lat: 10.2935, lng: 123.9017),
    ],
  ),

  // ── ROUTE 10G: Pardo → Magallanes ────────────────────────────────────────
  CebuRoute(
    code: '10G',
    title: 'Pardo to Magallanes',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 5.0,
    estimatedMinutes: 25,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Pardo → Colon → Jones Ave → Magallanes Street.',
    touristHighlights: ['Pardo Church', 'Colon Street', 'Magallanes Street'],
    stops: const [
      RouteStop(name: 'Pardo Church', lat: 10.2680, lng: 123.8797),
      RouteStop(name: 'Colon St', lat: 10.2935, lng: 123.9017),
      RouteStop(name: 'Jones Ave', lat: 10.2990, lng: 123.8942),
      RouteStop(name: 'Magallanes St', lat: 10.2948, lng: 123.9029),
    ],
  ),

  // ── ROUTE 10H: Bulacao → SM ──────────────────────────────────────────────
  CebuRoute(
    code: '10H',
    title: 'Bulacao to SM',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 9.0,
    estimatedMinutes: 45,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Bulacao → Tabunok → Colon → Fuente → Ayala → SM City.',
    touristHighlights: ['Tabunok', 'Colon Street', 'Ayala Center', 'SM City'],
    stops: const [
      RouteStop(name: 'Bulacao', lat: 10.2581, lng: 123.8618),
      RouteStop(name: 'Tabunok', lat: 10.2820, lng: 123.8860),
      RouteStop(name: 'Leon Kilat / Colon', lat: 10.2935, lng: 123.9017),
      RouteStop(name: 'Fuente Osmeña Circle', lat: 10.3113, lng: 123.8927),
      RouteStop(name: 'Ayala Center Cebu', lat: 10.3181, lng: 123.9053),
      RouteStop(name: 'SM City Cebu', lat: 10.3317, lng: 123.9126),
    ],
  ),

  // ── ROUTE 10M: Bulacao → SM via Minglanilla ──────────────────────────────
  CebuRoute(
    code: '10M',
    title: 'Bulacao to SM via Minglanilla',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 9.5,
    estimatedMinutes: 48,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Bulacao → Minglanilla junction → Naga → Colon → SM City.',
    touristHighlights: ['Minglanilla', 'Tabunok', 'SM City'],
    stops: const [
      RouteStop(name: 'Bulacao', lat: 10.2581, lng: 123.8618),
      RouteStop(name: 'Minglanilla Jct', lat: 10.2415, lng: 123.7993),
      RouteStop(name: 'Naga / Tabunok', lat: 10.2740, lng: 123.8780),
      RouteStop(name: 'Colon St', lat: 10.2935, lng: 123.9017),
      RouteStop(name: 'SM City Cebu', lat: 10.3317, lng: 123.9126),
    ],
  ),

  // ── ROUTE 11A: Inayawan → Colon ──────────────────────────────────────────
  CebuRoute(
    code: '11A',
    title: 'Inayawan to Colon',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 6.8,
    estimatedMinutes: 33,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Inayawan → Pardo → Basak → Guadalupe → Jakosalem → Colon.',
    touristHighlights: ['Inayawan', 'Guadalupe Church', 'Colon Street'],
    stops: const [
      RouteStop(name: 'Inayawan', lat: 10.2730, lng: 123.8700),
      RouteStop(name: 'Pardo Church', lat: 10.2680, lng: 123.8797),
      RouteStop(name: 'Basak San Nicolas', lat: 10.2795, lng: 123.8892),
      RouteStop(name: 'Guadalupe (Leon Kilat)', lat: 10.2995, lng: 123.8840),
      RouteStop(name: 'Jakosalem St', lat: 10.2979, lng: 123.8958),
      RouteStop(name: 'Colon St', lat: 10.2935, lng: 123.9017),
    ],
  ),

  // ── ROUTE 12D: Labangon → Colon ──────────────────────────────────────────
  CebuRoute(
    code: '12D',
    title: 'Labangon to Colon',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 5.5,
    estimatedMinutes: 28,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Labangon → Guadalupe → Leon Kilat → Jakosalem → Colon.',
    touristHighlights: ['Labangon', 'Guadalupe', 'Colon Street'],
    stops: const [
      RouteStop(name: 'Labangon Church', lat: 10.2909, lng: 123.8832),
      RouteStop(name: 'Guadalupe (Leon Kilat)', lat: 10.2995, lng: 123.8840),
      RouteStop(name: 'Leon Kilat St', lat: 10.2979, lng: 123.9003),
      RouteStop(name: 'Jakosalem St', lat: 10.2979, lng: 123.8958),
      RouteStop(name: 'Colon St', lat: 10.2935, lng: 123.9017),
    ],
  ),

  // ── ROUTE 12G: Labangon → SM ─────────────────────────────────────────────
  CebuRoute(
    code: '12G',
    title: 'Labangon to SM',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 6.8,
    estimatedMinutes: 33,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Labangon → Guadalupe → Fuente Osmeña → Ayala → SM City.',
    touristHighlights: ['Labangon', 'Fuente Osmeña', 'SM City'],
    stops: const [
      RouteStop(name: 'Labangon Church', lat: 10.2909, lng: 123.8832),
      RouteStop(name: 'Guadalupe (Leon Kilat)', lat: 10.2995, lng: 123.8840),
      RouteStop(name: 'Fuente Osmeña Circle', lat: 10.3113, lng: 123.8927),
      RouteStop(name: 'Ayala Center Cebu', lat: 10.3181, lng: 123.9053),
      RouteStop(name: 'SM City Cebu', lat: 10.3317, lng: 123.9126),
    ],
  ),

  // ── ROUTE 12I: Labangon → SM via Pardo ───────────────────────────────────
  CebuRoute(
    code: '12I',
    title: 'Labangon to SM via Pardo',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 7.2,
    estimatedMinutes: 36,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Labangon → Pardo → Colon → Fuente → Ayala → SM City.',
    touristHighlights: ['Pardo', 'Colon', 'SM City'],
    stops: const [
      RouteStop(name: 'Labangon Church', lat: 10.2909, lng: 123.8832),
      RouteStop(name: 'Pardo Church', lat: 10.2680, lng: 123.8797),
      RouteStop(name: 'Colon St', lat: 10.2935, lng: 123.9017),
      RouteStop(name: 'Fuente Osmeña Circle', lat: 10.3113, lng: 123.8927),
      RouteStop(name: 'Ayala Center Cebu', lat: 10.3181, lng: 123.9053),
      RouteStop(name: 'SM City Cebu', lat: 10.3317, lng: 123.9126),
    ],
  ),

  // ── ROUTE 12L: Labangon → Ayala ──────────────────────────────────────────
  CebuRoute(
    code: '12L',
    title: 'Labangon to Ayala',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 5.2,
    estimatedMinutes: 26,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Labangon → Guadalupe → Fuente Osmeña → Ayala Center.',
    touristHighlights: ['Guadalupe', 'Fuente Osmeña', 'Ayala Center'],
    stops: const [
      RouteStop(name: 'Labangon Church', lat: 10.2909, lng: 123.8832),
      RouteStop(name: 'Guadalupe (Leon Kilat)', lat: 10.2995, lng: 123.8840),
      RouteStop(name: 'Fuente Osmeña Circle', lat: 10.3113, lng: 123.8927),
      RouteStop(name: 'Ayala Center Cebu', lat: 10.3181, lng: 123.9053),
    ],
  ),

  // ── ROUTE 13B: Talamban → Carbon ─────────────────────────────────────────
  // Road: Talamban → Gorordo Ave → Lahug → IT Park → Fuente → Jones → Colon → Carbon
  CebuRoute(
    code: '13B',
    title: 'Talamban to Carbon',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 9.0,
    estimatedMinutes: 45,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Talamban → Gorordo Ave → Lahug → IT Park → Fuente Osmeña → Jones Ave → Colon → Carbon.',
    touristHighlights: ['Talamban Area', 'IT Park', 'Fuente Osmeña', 'Carbon Market'],
    stops: const [
      RouteStop(name: 'Talamban', lat: 10.3638, lng: 123.9105),
      RouteStop(name: 'Gorordo Ave / Lahug', lat: 10.3380, lng: 123.8980),
      RouteStop(name: 'IT Park / Cyberzone', lat: 10.3342, lng: 123.9053),
      RouteStop(name: 'Escario / Capitol', lat: 10.3227, lng: 123.8939),
      RouteStop(name: 'Fuente Osmeña Circle', lat: 10.3113, lng: 123.8927),
      RouteStop(name: 'Jones Ave', lat: 10.2990, lng: 123.8942),
      RouteStop(name: 'Colon St', lat: 10.2935, lng: 123.9017),
      RouteStop(name: 'Carbon Market', lat: 10.2909, lng: 123.8998),
    ],
  ),

  // ── ROUTE 13C: Talamban → Colon via Busay ────────────────────────────────
  CebuRoute(
    code: '13C',
    title: 'Talamban to Colon via Busay',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 9.5,
    estimatedMinutes: 47,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Talamban → Busay Rd → Lahug → Capitol → Fuente → Colon.',
    touristHighlights: ['Busay Hills', 'Capitol Building', 'Colon Street'],
    stops: const [
      RouteStop(name: 'Talamban', lat: 10.3638, lng: 123.9105),
      RouteStop(name: 'Busay Rd', lat: 10.3600, lng: 123.8850),
      RouteStop(name: 'Lahug / Camp Lapulapu', lat: 10.3432, lng: 123.8960),
      RouteStop(name: 'Cebu Provincial Capitol', lat: 10.3227, lng: 123.8939),
      RouteStop(name: 'Fuente Osmeña Circle', lat: 10.3113, lng: 123.8927),
      RouteStop(name: 'Colon St', lat: 10.2935, lng: 123.9017),
    ],
  ),

  // ── ROUTE 13H: Pit-os → Mandaue ──────────────────────────────────────────
  CebuRoute(
    code: '13H',
    title: 'Pit-os to Mandaue',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 7.5,
    estimatedMinutes: 38,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Pit-os → Talamban → Cabancalan → Mantuyong → Mandaue City Hall.',
    touristHighlights: ['Pit-os', 'Talamban', 'Mandaue City Hall'],
    stops: const [
      RouteStop(name: 'Pit-os', lat: 10.3751, lng: 123.9133),
      RouteStop(name: 'Talamban', lat: 10.3638, lng: 123.9105),
      RouteStop(name: 'Cabancalan', lat: 10.3521, lng: 123.9210),
      RouteStop(name: 'Mantuyong', lat: 10.3466, lng: 123.9247),
      RouteStop(name: 'Mandaue City Hall', lat: 10.3236, lng: 123.9217),
    ],
  ),

  // ── ROUTE 14D: Ayala → Colon ─────────────────────────────────────────────
  CebuRoute(
    code: '14D',
    title: 'Ayala to Colon',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 3.2,
    estimatedMinutes: 16,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Ayala Center → Fuente Osmeña → Pelaez/Sto. Rosario → Colon.',
    touristHighlights: ['Ayala Center', 'Fuente Osmeña', 'Colon Street'],
    stops: const [
      RouteStop(name: 'Ayala Center Cebu', lat: 10.3181, lng: 123.9053),
      RouteStop(name: 'Fuente Osmeña Circle', lat: 10.3113, lng: 123.8927),
      RouteStop(name: 'Sto. Rosario / Pelaez', lat: 10.2998, lng: 123.8936),
      RouteStop(name: 'Colon St', lat: 10.2935, lng: 123.9017),
    ],
  ),

  // ── ROUTE 17B: Apas → Carbon ─────────────────────────────────────────────
  // Source: cebujeepneyroute.wordpress.com (Apas Lahug map)
  // Road: Apas/Nivel Hills → Lahug → Capitol → Fuente → Jones → Colon → Carbon
  CebuRoute(
    code: '17B',
    title: 'Apas to Carbon',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 6.5,
    estimatedMinutes: 32,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Apas → Nivel Hills → Lahug → Capitol → Fuente Osmeña → Jones → Colon → Carbon.',
    touristHighlights: ['Apas / Nivel Hills', 'Capitol Building', 'Carbon Market'],
    stops: const [
      RouteStop(name: 'Apas / Nivel Hills', lat: 10.3480, lng: 123.9010),
      RouteStop(name: 'Lahug / Camp Lapulapu', lat: 10.3432, lng: 123.8960),
      RouteStop(name: 'Cebu Provincial Capitol', lat: 10.3227, lng: 123.8939),
      RouteStop(name: 'Fuente Osmeña Circle', lat: 10.3113, lng: 123.8927),
      RouteStop(name: 'Jones Ave', lat: 10.2990, lng: 123.8942),
      RouteStop(name: 'Colon St', lat: 10.2935, lng: 123.9017),
      RouteStop(name: 'Carbon Market', lat: 10.2909, lng: 123.8998),
    ],
  ),

  // ── ROUTE 17C: Apas → Carbon via Nivel Hills ─────────────────────────────
  CebuRoute(
    code: '17C',
    title: 'Apas to Carbon via Nivel Hills',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 6.8,
    estimatedMinutes: 34,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Apas → Nivel Hills → Lahug → Fuente → Carbon.',
    touristHighlights: ['Nivel Hills', 'Lahug Area', 'Carbon Market'],
    stops: const [
      RouteStop(name: 'Apas', lat: 10.3480, lng: 123.9010),
      RouteStop(name: 'Nivel Hills', lat: 10.3510, lng: 123.9050),
      RouteStop(name: 'Lahug / Gorordo', lat: 10.3380, lng: 123.8980),
      RouteStop(name: 'Fuente Osmeña Circle', lat: 10.3113, lng: 123.8927),
      RouteStop(name: 'Carbon Market', lat: 10.2909, lng: 123.8998),
    ],
  ),

  // ── ROUTE 17D: Apas → Carbon via Gaisano ─────────────────────────────────
  CebuRoute(
    code: '17D',
    title: 'Apas to Carbon via Gaisano Country',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 7.0,
    estimatedMinutes: 35,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Apas → Gaisano Country Mall → Banilad → Fuente → Carbon.',
    touristHighlights: ['Gaisano Country Mall', 'Banilad', 'Carbon Market'],
    stops: const [
      RouteStop(name: 'Apas', lat: 10.3480, lng: 123.9010),
      RouteStop(name: 'Gaisano Country Mall', lat: 10.3180, lng: 123.9030),
      RouteStop(name: 'Fuente Osmeña Circle', lat: 10.3113, lng: 123.8927),
      RouteStop(name: 'Jones Ave', lat: 10.2990, lng: 123.8942),
      RouteStop(name: 'Carbon Market', lat: 10.2909, lng: 123.8998),
    ],
  ),

  // ── ROUTE 20A: Ayala → Mandaue ───────────────────────────────────────────
  CebuRoute(
    code: '20A',
    title: 'Ayala to Mandaue',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 5.0,
    estimatedMinutes: 25,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Ayala Center → SM City → T. Padilla → Mandaue City Hall.',
    touristHighlights: ['Ayala Center', 'SM City Cebu', 'Mandaue City Hall'],
    stops: const [
      RouteStop(name: 'Ayala Center Cebu', lat: 10.3181, lng: 123.9053),
      RouteStop(name: 'SM City Cebu', lat: 10.3317, lng: 123.9126),
      RouteStop(name: 'T. Padilla Extension', lat: 10.3398, lng: 123.9120),
      RouteStop(name: 'North Bus Terminal', lat: 10.3507, lng: 123.9133),
      RouteStop(name: 'Mandaue City Hall', lat: 10.3236, lng: 123.9217),
    ],
  ),

  // ── ROUTE 21A: Mandaue → Cathedral ───────────────────────────────────────
  CebuRoute(
    code: '21A',
    title: 'Mandaue to Cathedral',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 6.2,
    estimatedMinutes: 30,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Mandaue City → Mabolo → Fuente Osmeña → Colon → Cebu Metropolitan Cathedral.',
    touristHighlights: ['Mandaue City Hall', 'Fuente Osmeña', 'Cebu Cathedral'],
    stops: const [
      RouteStop(name: 'Mandaue City Hall', lat: 10.3236, lng: 123.9217),
      RouteStop(name: 'Mabolo (Gorordo)', lat: 10.3268, lng: 123.9068),
      RouteStop(name: 'Fuente Osmeña Circle', lat: 10.3113, lng: 123.8927),
      RouteStop(name: 'Colon St', lat: 10.2935, lng: 123.9017),
      RouteStop(name: 'Cebu Metropolitan Cathedral', lat: 10.2924, lng: 123.9022,
          description: 'Metropolitan Cathedral of Cebu'),
    ],
  ),

  // ── ROUTE 22A: Mandaue → Cathedral via Subangdaku ────────────────────────
  CebuRoute(
    code: '22A',
    title: 'Mandaue to Cathedral via Subangdaku',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 6.5,
    estimatedMinutes: 32,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Mandaue → Subangdaku → Jakosalem → Colon → Cathedral.',
    touristHighlights: ['Subangdaku', 'Jakosalem St', 'Cebu Cathedral'],
    stops: const [
      RouteStop(name: 'Mandaue City Hall', lat: 10.3236, lng: 123.9217),
      RouteStop(name: 'Subangdaku', lat: 10.3201, lng: 123.9167),
      RouteStop(name: 'Jakosalem St', lat: 10.2979, lng: 123.8958),
      RouteStop(name: 'Colon St', lat: 10.2935, lng: 123.9017),
      RouteStop(name: 'Cebu Metropolitan Cathedral', lat: 10.2924, lng: 123.9022),
    ],
  ),

  // ── ROUTE 22D: Mandaue → Cathedral via Tipolo ────────────────────────────
  CebuRoute(
    code: '22D',
    title: 'Mandaue to Cathedral via Tipolo',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 6.8,
    estimatedMinutes: 34,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Mandaue → Tipolo → SM City → Ayala → Fuente → Cathedral.',
    touristHighlights: ['Tipolo', 'SM City', 'Cebu Cathedral'],
    stops: const [
      RouteStop(name: 'Mandaue City Hall', lat: 10.3236, lng: 123.9217),
      RouteStop(name: 'Tipolo', lat: 10.3286, lng: 123.9178),
      RouteStop(name: 'SM City Cebu', lat: 10.3317, lng: 123.9126),
      RouteStop(name: 'Ayala Center Cebu', lat: 10.3181, lng: 123.9053),
      RouteStop(name: 'Fuente Osmeña Circle', lat: 10.3113, lng: 123.8927),
      RouteStop(name: 'Cebu Metropolitan Cathedral', lat: 10.2924, lng: 123.9022),
    ],
  ),

  // ── ROUTE 22I: Mandaue → Gaisano Country ─────────────────────────────────
  CebuRoute(
    code: '22I',
    title: 'Mandaue to Gaisano Country Mall',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 5.5,
    estimatedMinutes: 28,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Mandaue → Subangdaku → Mabolo → Ayala → Gaisano Country Mall.',
    touristHighlights: ['Mandaue', 'Ayala Center', 'Gaisano Country Mall'],
    stops: const [
      RouteStop(name: 'Mandaue City Hall', lat: 10.3236, lng: 123.9217),
      RouteStop(name: 'Subangdaku', lat: 10.3201, lng: 123.9167),
      RouteStop(name: 'Mabolo (Gorordo)', lat: 10.3268, lng: 123.9068),
      RouteStop(name: 'Ayala Center Cebu', lat: 10.3181, lng: 123.9053),
      RouteStop(name: 'Gaisano Country Mall', lat: 10.3180, lng: 123.9030),
    ],
  ),

  // ── ROUTE 23D: Parkmall → Opon ───────────────────────────────────────────
  CebuRoute(
    code: '23D',
    title: 'Parkmall to Opon',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 4.2,
    estimatedMinutes: 22,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Parkmall → Basak Mandaue → Mactan Bridge 1 → Pusok → Opon Public Market.',
    touristHighlights: ['Parkmall', 'Mactan Bridge', 'Opon Public Market'],
    stops: const [
      RouteStop(name: 'Parkmall PUJ Terminal', lat: 10.3436, lng: 123.9285),
      RouteStop(name: 'Basak Mandaue', lat: 10.3398, lng: 123.9302),
      RouteStop(name: 'Mactan Bridge 1', lat: 10.3157, lng: 123.9409),
      RouteStop(name: 'Pusok', lat: 10.3127, lng: 123.9487),
      RouteStop(name: 'Opon Public Market', lat: 10.3069, lng: 123.9505),
    ],
  ),

  // ── ROUTE 62B: Pit-os → Carbon ───────────────────────────────────────────
  CebuRoute(
    code: '62B',
    title: 'Pit-os to Carbon',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 10.0,
    estimatedMinutes: 50,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Pit-os → Talamban → Lahug → IT Park → Fuente → Jones → Colon → Carbon.',
    touristHighlights: ['Pit-os', 'Talamban', 'IT Park', 'Carbon Market'],
    stops: const [
      RouteStop(name: 'Pit-os', lat: 10.3751, lng: 123.9133),
      RouteStop(name: 'Talamban', lat: 10.3638, lng: 123.9105),
      RouteStop(name: 'Lahug / Gorordo', lat: 10.3380, lng: 123.8980),
      RouteStop(name: 'IT Park / Cyberzone', lat: 10.3342, lng: 123.9053),
      RouteStop(name: 'Fuente Osmeña Circle', lat: 10.3113, lng: 123.8927),
      RouteStop(name: 'Jones Ave', lat: 10.2990, lng: 123.8942),
      RouteStop(name: 'Colon St', lat: 10.2935, lng: 123.9017),
      RouteStop(name: 'Carbon Market', lat: 10.2909, lng: 123.8998),
    ],
  ),

  // ── ROUTE MI-01A: Mactan → Punta Engano ──────────────────────────────────
  CebuRoute(
    code: 'MI-01A',
    title: 'Mactan to Punta Engano',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 5.5,
    estimatedMinutes: 28,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Mactan Shrine → Pusok → Maribago → Buyong → Punta Engano Lighthouse.',
    touristHighlights: ['Mactan Shrine', 'Maribago Beach', 'Punta Engano Lighthouse'],
    stops: const [
      RouteStop(name: 'Mactan Shrine / Opon', lat: 10.3080, lng: 123.9505),
      RouteStop(name: 'Pusok', lat: 10.3127, lng: 123.9487),
      RouteStop(name: 'Maribago', lat: 10.2940, lng: 124.0010),
      RouteStop(name: 'Buyong', lat: 10.2860, lng: 124.0100),
      RouteStop(name: 'Punta Engano', lat: 10.2780, lng: 124.0195),
    ],
  ),

  // ── ROUTE MI-02B: Mandaue → Parkmall ─────────────────────────────────────
  CebuRoute(
    code: 'MI-02B',
    title: 'Mandaue to Parkmall',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 4.5,
    estimatedMinutes: 22,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Mandaue City Hall → Subangdaku → Mactan Bridge 1 → Basak → Parkmall.',
    touristHighlights: ['Mandaue City Hall', 'Mactan Bridge', 'Parkmall'],
    stops: const [
      RouteStop(name: 'Mandaue City Hall', lat: 10.3236, lng: 123.9217),
      RouteStop(name: 'Subangdaku', lat: 10.3201, lng: 123.9167),
      RouteStop(name: 'Mactan Bridge 1', lat: 10.3157, lng: 123.9409),
      RouteStop(name: 'Basak Mandaue', lat: 10.3398, lng: 123.9302),
      RouteStop(name: 'Parkmall PUJ Terminal', lat: 10.3436, lng: 123.9285),
    ],
  ),

  // ── ROUTE MI-03A: Cordova → Lapu-Lapu ────────────────────────────────────
  CebuRoute(
    code: 'MI-03A',
    title: 'Cordova to Lapu-Lapu',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 6.2,
    estimatedMinutes: 32,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Cordova Town Hall → Pilipog → Gabi → Pajac → Lapu-Lapu City Hall.',
    touristHighlights: ['Cordova Town Hall', 'Gabi Beach', 'Lapu-Lapu City Hall'],
    stops: const [
      RouteStop(name: 'Cordova Town Hall', lat: 10.2534, lng: 123.9567),
      RouteStop(name: 'Pilipog', lat: 10.2620, lng: 123.9640),
      RouteStop(name: 'Gabi', lat: 10.2720, lng: 123.9720),
      RouteStop(name: 'Pajac', lat: 10.2910, lng: 123.9600),
      RouteStop(name: 'Lapu-Lapu City Hall', lat: 10.3069, lng: 123.9505),
    ],
  ),

  // ── ROUTE MI-03B: Mactan → Cordova ───────────────────────────────────────
  CebuRoute(
    code: 'MI-03B',
    title: 'Mactan to Cordova',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 5.8,
    estimatedMinutes: 29,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Mactan → Pusok → Lapu-Lapu City Hall → Pajac → Gabi → Cordova.',
    touristHighlights: ['Mactan Airport Area', 'Lapu-Lapu Shrine', 'Cordova Reef Garden'],
    stops: const [
      RouteStop(name: 'Mactan / Opon', lat: 10.3080, lng: 123.9505),
      RouteStop(name: 'Pusok', lat: 10.3127, lng: 123.9487),
      RouteStop(name: 'Lapu-Lapu City Hall', lat: 10.3069, lng: 123.9505),
      RouteStop(name: 'Pajac', lat: 10.2910, lng: 123.9600),
      RouteStop(name: 'Gabi', lat: 10.2720, lng: 123.9720),
      RouteStop(name: 'Cordova Town Hall', lat: 10.2534, lng: 123.9567),
    ],
  ),

  // ── ROUTE MI-04A: Mactan → Tamiya ────────────────────────────────────────
  CebuRoute(
    code: 'MI-04A',
    title: 'Mactan to Tamiya',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 4.2,
    estimatedMinutes: 22,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Mactan Export Zone → Pusok → Ibo → Gun-ob → Tamiya.',
    touristHighlights: ['Mactan Export Zone', 'Ibo Beach', 'Tamiya'],
    stops: const [
      RouteStop(name: 'Mactan Export Zone', lat: 10.3111, lng: 123.9794),
      RouteStop(name: 'Pusok', lat: 10.3127, lng: 123.9487),
      RouteStop(name: 'Ibo', lat: 10.3010, lng: 123.9810),
      RouteStop(name: 'Gun-ob', lat: 10.2920, lng: 123.9850),
      RouteStop(name: 'Tamiya', lat: 10.2810, lng: 123.9900),
    ],
  ),

  // ── ROUTE MI-05A: Mactan → Opon ──────────────────────────────────────────
  CebuRoute(
    code: 'MI-05A',
    title: 'Mactan to Opon',
    vehicleType: 'Jeepney',
    baseFare: 13.00,
    distanceKm: 3.5,
    estimatedMinutes: 18,
    vehicleColor: const Color(0xFFB8860B),
    description: 'Mactan Export Zone → Pusok → Pajac → Opon Public Market.',
    touristHighlights: ['Mactan Export Zone', 'Pusok', 'Opon Public Market'],
    stops: const [
      RouteStop(name: 'Mactan Export Zone', lat: 10.3111, lng: 123.9794),
      RouteStop(name: 'Pusok', lat: 10.3127, lng: 123.9487),
      RouteStop(name: 'Pajac', lat: 10.2910, lng: 123.9600),
      RouteStop(name: 'Opon Public Market', lat: 10.3069, lng: 123.9505),
    ],
  ),

  // ════════════════════════════════════════════════════════════════════════════
  // CERES BUS ROUTES
  // ════════════════════════════════════════════════════════════════════════════

  CebuRoute(
    code: 'CB-01',
    title: 'Cebu City to Danao',
    vehicleType: 'Ceres Bus',
    baseFare: 13.00,
    distanceKm: 28.0,
    estimatedMinutes: 60,
    vehicleColor: const Color(0xFF1E5CB3),
    description: 'North Cebu route from North Bus Terminal to Danao City via Consolacion and Liloan.',
    touristHighlights: ['North Bus Terminal', 'Consolacion Church', 'Danao Heritage Park'],
    stops: const [
      RouteStop(name: 'North Bus Terminal', lat: 10.3507, lng: 123.9133),
      RouteStop(name: 'Mandaue City', lat: 10.3236, lng: 123.9217),
      RouteStop(name: 'Consolacion', lat: 10.3712, lng: 123.9620),
      RouteStop(name: 'Liloan', lat: 10.3920, lng: 123.9808),
      RouteStop(name: 'Compostela', lat: 10.4540, lng: 123.9600),
      RouteStop(name: 'Danao City', lat: 10.5215, lng: 124.0130),
    ],
  ),

  CebuRoute(
    code: 'CB-02',
    title: 'Cebu City to Bogo',
    vehicleType: 'Ceres Bus',
    baseFare: 13.00,
    distanceKm: 63.0,
    estimatedMinutes: 120,
    vehicleColor: const Color(0xFF1E5CB3),
    description: 'Scenic north Cebu route from North Terminal to Bogo City.',
    touristHighlights: ['Danao Heritage Park', 'Carmen Hills', 'Bogo Cathedral'],
    stops: const [
      RouteStop(name: 'North Bus Terminal', lat: 10.3507, lng: 123.9133),
      RouteStop(name: 'Mandaue City', lat: 10.3236, lng: 123.9217),
      RouteStop(name: 'Consolacion', lat: 10.3712, lng: 123.9620),
      RouteStop(name: 'Liloan', lat: 10.3920, lng: 123.9808),
      RouteStop(name: 'Danao City', lat: 10.5215, lng: 124.0130),
      RouteStop(name: 'Carmen', lat: 10.5907, lng: 124.0178),
      RouteStop(name: 'Sogod', lat: 10.7013, lng: 124.0137),
      RouteStop(name: 'Bogo City', lat: 11.0510, lng: 124.0063),
    ],
  ),

  CebuRoute(
    code: 'CB-03',
    title: 'Cebu City to Hagnaya',
    vehicleType: 'Ceres Bus',
    baseFare: 13.00,
    distanceKm: 71.0,
    estimatedMinutes: 150,
    vehicleColor: const Color(0xFF1E5CB3),
    description: 'North route to Hagnaya Port — gateway to Bantayan Island.',
    touristHighlights: ['Danao Park', 'Bogo Cathedral', 'Hagnaya Port (to Bantayan)'],
    stops: const [
      RouteStop(name: 'North Bus Terminal', lat: 10.3507, lng: 123.9133),
      RouteStop(name: 'Mandaue City', lat: 10.3236, lng: 123.9217),
      RouteStop(name: 'Liloan', lat: 10.3920, lng: 123.9808),
      RouteStop(name: 'Danao City', lat: 10.5215, lng: 124.0130),
      RouteStop(name: 'Carmen', lat: 10.5907, lng: 124.0178),
      RouteStop(name: 'Bogo City', lat: 11.0510, lng: 124.0063),
      RouteStop(name: 'San Remigio', lat: 11.0810, lng: 123.9540),
      RouteStop(name: 'Hagnaya Port', lat: 11.0980, lng: 123.9210),
    ],
  ),

  CebuRoute(
    code: 'CB-04',
    title: 'Cebu City to Maya',
    vehicleType: 'Ceres Bus',
    baseFare: 13.00,
    distanceKm: 87.0,
    estimatedMinutes: 180,
    vehicleColor: const Color(0xFF1E5CB3),
    description: 'Long route to Maya Port — gateway to Malapascua Island.',
    touristHighlights: ['Bogo Cathedral', 'Medellin', 'Maya Port (to Malapascua)'],
    stops: const [
      RouteStop(name: 'North Bus Terminal', lat: 10.3507, lng: 123.9133),
      RouteStop(name: 'Mandaue City', lat: 10.3236, lng: 123.9217),
      RouteStop(name: 'Consolacion', lat: 10.3712, lng: 123.9620),
      RouteStop(name: 'Danao City', lat: 10.5215, lng: 124.0130),
      RouteStop(name: 'Carmen', lat: 10.5907, lng: 124.0178),
      RouteStop(name: 'Bogo City', lat: 11.0510, lng: 124.0063),
      RouteStop(name: 'Medellin', lat: 11.1310, lng: 123.9600),
      RouteStop(name: 'Daanbantayan', lat: 11.2520, lng: 124.0000),
      RouteStop(name: 'Maya Port', lat: 11.3200, lng: 124.0290),
    ],
  ),

  CebuRoute(
    code: 'CB-05',
    title: 'Cebu City to Toledo',
    vehicleType: 'Ceres Bus',
    baseFare: 13.00,
    distanceKm: 35.0,
    estimatedMinutes: 75,
    vehicleColor: const Color(0xFF1E5CB3),
    description: 'West Cebu route through Talisay, Minglanilla and Pinamungajan to Toledo City.',
    touristHighlights: ['Talisay City', 'Pinamungajan Church', 'Toledo City Hall'],
    stops: const [
      RouteStop(name: 'South Bus Terminal', lat: 10.2882, lng: 123.8769),
      RouteStop(name: 'Talisay City Hall', lat: 10.2444, lng: 123.8486),
      RouteStop(name: 'Minglanilla', lat: 10.2415, lng: 123.7993),
      RouteStop(name: 'San Fernando', lat: 10.1703, lng: 123.7201),
      RouteStop(name: 'Pinamungajan', lat: 10.2693, lng: 123.5789),
      RouteStop(name: 'Toledo City', lat: 10.3773, lng: 123.6388),
    ],
  ),

  CebuRoute(
    code: 'CB-06',
    title: 'Cebu City to Moalboal',
    vehicleType: 'Ceres Bus',
    baseFare: 13.00,
    distanceKm: 89.0,
    estimatedMinutes: 150,
    vehicleColor: const Color(0xFF1E5CB3),
    description: 'South Cebu coastal route to Moalboal, famous for the sardine run and diving.',
    touristHighlights: ['Carcar Heritage Town', 'Barili Church', 'Moalboal Sardine Run'],
    stops: const [
      RouteStop(name: 'South Bus Terminal', lat: 10.2882, lng: 123.8769),
      RouteStop(name: 'Talisay City Hall', lat: 10.2444, lng: 123.8486),
      RouteStop(name: 'Naga City', lat: 10.2101, lng: 123.7574),
      RouteStop(name: 'Carcar City', lat: 10.1064, lng: 123.6413),
      RouteStop(name: 'Barili', lat: 10.1161, lng: 123.5317),
      RouteStop(name: 'Dumanjug', lat: 10.0589, lng: 123.4714),
      RouteStop(name: 'Moalboal', lat: 9.9382, lng: 123.4000),
    ],
  ),

  CebuRoute(
    code: 'CB-07',
    title: 'Cebu City to Oslob',
    vehicleType: 'Ceres Bus',
    baseFare: 13.00,
    distanceKm: 108.0,
    estimatedMinutes: 180,
    vehicleColor: const Color(0xFF1E5CB3),
    description: 'South route to Oslob, famous for whale shark watching.',
    touristHighlights: ['Carcar Heritage Town', 'Argao Church', 'Oslob Whale Sharks'],
    stops: const [
      RouteStop(name: 'South Bus Terminal', lat: 10.2882, lng: 123.8769),
      RouteStop(name: 'Talisay City Hall', lat: 10.2444, lng: 123.8486),
      RouteStop(name: 'Naga City', lat: 10.2101, lng: 123.7574),
      RouteStop(name: 'Carcar City', lat: 10.1064, lng: 123.6413),
      RouteStop(name: 'Sibonga', lat: 10.0329, lng: 123.5672),
      RouteStop(name: 'Argao', lat: 9.8833, lng: 123.6000),
      RouteStop(name: 'Dalaguete', lat: 9.7611, lng: 123.5333),
      RouteStop(name: 'Oslob', lat: 9.5195, lng: 123.4310),
    ],
  ),

  CebuRoute(
    code: 'CB-10',
    title: 'Cebu City to Carcar',
    vehicleType: 'Ceres Bus',
    baseFare: 13.00,
    distanceKm: 40.0,
    estimatedMinutes: 80,
    vehicleColor: const Color(0xFF1E5CB3),
    description: 'Route to Carcar Heritage City, known for chicharon and lechon.',
    touristHighlights: ['Talisay City', 'Minglanilla', 'Carcar Heritage Town'],
    stops: const [
      RouteStop(name: 'South Bus Terminal', lat: 10.2882, lng: 123.8769),
      RouteStop(name: 'Talisay City Hall', lat: 10.2444, lng: 123.8486),
      RouteStop(name: 'Minglanilla', lat: 10.2415, lng: 123.7993),
      RouteStop(name: 'Naga City', lat: 10.2101, lng: 123.7574),
      RouteStop(name: 'San Fernando', lat: 10.1703, lng: 123.7201),
      RouteStop(name: 'Carcar City', lat: 10.1064, lng: 123.6413),
    ],
  ),

  CebuRoute(
    code: 'CB-12',
    title: 'Cebu City to Talisay',
    vehicleType: 'Ceres Bus',
    baseFare: 13.00,
    distanceKm: 12.0,
    estimatedMinutes: 30,
    vehicleColor: const Color(0xFF1E5CB3),
    description: 'Short south route from South Terminal to Talisay City Hall.',
    touristHighlights: ['Bulacao', 'Tabunok Market', 'Talisay City Hall'],
    stops: const [
      RouteStop(name: 'South Bus Terminal', lat: 10.2882, lng: 123.8769),
      RouteStop(name: 'Bulacao', lat: 10.2581, lng: 123.8618),
      RouteStop(name: 'Tabunok', lat: 10.2820, lng: 123.8860),
      RouteStop(name: 'Linao', lat: 10.2620, lng: 123.8620),
      RouteStop(name: 'Talisay City Hall', lat: 10.2444, lng: 123.8486),
    ],
  ),

  // ════════════════════════════════════════════════════════════════════════════
  // V-HIRE ROUTES
  // ════════════════════════════════════════════════════════════════════════════

  CebuRoute(
    code: 'VH-01',
    title: 'Cebu City to Talisay',
    vehicleType: 'V-Hire',
    baseFare: 10.00,
    distanceKm: 12.0,
    estimatedMinutes: 28,
    vehicleColor: Colors.green,
    description: 'Fast V-Hire from South Terminal to Talisay City via Bulacao and Tabunok.',
    touristHighlights: ['South Terminal', 'Tabunok', 'Talisay Heritage'],
    stops: const [
      RouteStop(name: 'South Bus Terminal', lat: 10.2882, lng: 123.8769),
      RouteStop(name: 'Bulacao', lat: 10.2581, lng: 123.8618),
      RouteStop(name: 'Tabunok', lat: 10.2820, lng: 123.8860),
      RouteStop(name: 'Linao', lat: 10.2620, lng: 123.8620),
      RouteStop(name: 'Talisay City Hall', lat: 10.2444, lng: 123.8486),
    ],
  ),

  CebuRoute(
    code: 'VH-02',
    title: 'Cebu City to Carcar',
    vehicleType: 'V-Hire',
    baseFare: 10.00,
    distanceKm: 40.0,
    estimatedMinutes: 75,
    vehicleColor: Colors.green,
    description: 'V-Hire route to Carcar passing south Cebu towns.',
    touristHighlights: ['Talisay', 'Minglanilla Church', 'Carcar Lechon'],
    stops: const [
      RouteStop(name: 'South Bus Terminal', lat: 10.2882, lng: 123.8769),
      RouteStop(name: 'Talisay City Hall', lat: 10.2444, lng: 123.8486),
      RouteStop(name: 'Minglanilla', lat: 10.2415, lng: 123.7993),
      RouteStop(name: 'Naga City', lat: 10.2101, lng: 123.7574),
      RouteStop(name: 'San Fernando', lat: 10.1703, lng: 123.7201),
      RouteStop(name: 'Carcar City', lat: 10.1064, lng: 123.6413),
    ],
  ),

  CebuRoute(
    code: 'VH-07',
    title: 'Cebu City to Mandaue',
    vehicleType: 'V-Hire',
    baseFare: 10.00,
    distanceKm: 8.0,
    estimatedMinutes: 20,
    vehicleColor: Colors.green,
    description: 'Quick V-Hire from Colon via Fuente and Ayala to Mandaue City.',
    touristHighlights: ['Fuente Osmeña', 'Ayala Center', 'Mandaue City Hall'],
    stops: const [
      RouteStop(name: 'Colon St', lat: 10.2935, lng: 123.9017),
      RouteStop(name: 'Fuente Osmeña Circle', lat: 10.3113, lng: 123.8927),
      RouteStop(name: 'Ayala Center Cebu', lat: 10.3181, lng: 123.9053),
      RouteStop(name: 'Mabolo (Gorordo)', lat: 10.3268, lng: 123.9068),
      RouteStop(name: 'Subangdaku', lat: 10.3201, lng: 123.9167),
      RouteStop(name: 'Mandaue City Hall', lat: 10.3236, lng: 123.9217),
    ],
  ),

  CebuRoute(
    code: 'VH-08',
    title: 'Cebu City to Lapu-Lapu',
    vehicleType: 'V-Hire',
    baseFare: 10.00,
    distanceKm: 15.0,
    estimatedMinutes: 35,
    vehicleColor: Colors.green,
    description: 'V-Hire across Mactan Bridge to Lapu-Lapu City.',
    touristHighlights: ['Mandaue City', 'Mactan Bridge', 'Lapu-Lapu Shrine'],
    stops: const [
      RouteStop(name: 'Colon St', lat: 10.2935, lng: 123.9017),
      RouteStop(name: 'Fuente Osmeña Circle', lat: 10.3113, lng: 123.8927),
      RouteStop(name: 'Ayala Center Cebu', lat: 10.3181, lng: 123.9053),
      RouteStop(name: 'Mabolo (Gorordo)', lat: 10.3268, lng: 123.9068),
      RouteStop(name: 'Mandaue City Hall', lat: 10.3236, lng: 123.9217),
      RouteStop(name: 'Mactan Bridge 1', lat: 10.3157, lng: 123.9409),
      RouteStop(name: 'Pusok', lat: 10.3127, lng: 123.9487),
      RouteStop(name: 'Lapu-Lapu City Hall', lat: 10.3069, lng: 123.9505),
    ],
  ),

  CebuRoute(
    code: 'VH-10',
    title: 'Mandaue to Lapu-Lapu',
    vehicleType: 'V-Hire',
    baseFare: 10.00,
    distanceKm: 10.0,
    estimatedMinutes: 22,
    vehicleColor: Colors.green,
    description: 'V-Hire from Mandaue via Marcelo Fernan Bridge to Lapu-Lapu City.',
    touristHighlights: ['Marcelo Fernan Bridge', 'Basak Mandaue', 'Lapu-Lapu City'],
    stops: const [
      RouteStop(name: 'Mandaue City Hall', lat: 10.3236, lng: 123.9217),
      RouteStop(name: 'Marcelo Fernan Bridge', lat: 10.3350, lng: 123.9455),
      RouteStop(name: 'Basak Mandaue', lat: 10.3398, lng: 123.9302),
      RouteStop(name: 'Pusok', lat: 10.3127, lng: 123.9487),
      RouteStop(name: 'Lapu-Lapu City Hall', lat: 10.3069, lng: 123.9505),
    ],
  ),
];