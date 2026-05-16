import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:geolocator/geolocator.dart';
import 'route_data.dart';
import 'route_detail_page.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  int _selectedIndex = 1;
  final TextEditingController _searchController = TextEditingController();
  String? _selectedPrivilege;
  String? _selectedRouteCode;

  // ── All route data (text-based for search) ────────────────────────────────
  final List<_RouteData> _routes = [
    _RouteData(code: '01C', title: 'Private to Colon',
      stops: 'Private (SWU) → Sacred Heart Hospital → E-Mall/Urgello → L. Kilat St → Metro Gaisano Colon → Colon St',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 3.2),
    _RouteData(code: '01K', title: 'Urgello to Parkmall',
      stops: 'Urgello/SWU → E-Mall/L. Kilat → Colon St → Colonnade/Pelaez → MJ Cuenco/NSO → V. Gullas/CITU → Gaisano Country Mall → SM City Cebu → North Bus Terminal → Parkmall',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 7.2),
    _RouteData(code: '02B', title: 'South Bus Terminal to Colon',
      stops: 'South Bus Terminal → Labangon → Guadalupe (Leon Kilat) → Urgello → L. Kilat St → Colon St',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 4.8),
    _RouteData(code: '03A', title: 'Mabolo to Carbon',
      stops: 'Mabolo (Gorordo Ave) → Hipodromo/MJ Cuenco → Mango Ave → Fuente Osmeña Circle → Robinsons Fuente → Jones Ave → Colon St → Carbon Market',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 5.0),
    _RouteData(code: '03B', title: 'Mabolo to Carbon via Jones',
      stops: 'Sindulan/Mabolo → Carwash → MJ Cuenco/Hipodromo → Carreta Cemetery → Mango Ave → Fuente Osmeña → Crown Regency/Jones Ave → Osmena Blvd/Abellana → CNU/SSS → GV Tower/Colon → Metro Colon → Carbon Market',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 5.2),
    _RouteData(code: '03L', title: 'Mabolo to Carbon via Lahug',
      stops: 'Mabolo (Gorordo Ave) → Lahug/Gorordo → Escario St → Fuente Osmeña Circle → Jones Ave → Colon St → Carbon Market',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 5.5),
    _RouteData(code: '03Q', title: 'Ayala to SM',
      stops: 'Ayala Center Cebu → Mabolo (Gorordo Ave) → IT Park/Cyberzone → SM City Cebu',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 3.2),
    _RouteData(code: '04B', title: 'Lahug to Carbon',
      stops: 'Camp Lapulapu (Lahug) → Salinas Drive → JY Square Mall → UP Cebu/Harolds Hotel → Escario St/Cebu Doctors → Cebu Provincial Capitol → Osmena Blvd/CNU → Fuente Osmeña Circle → Crown Regency/Jones Ave → SSS/Metro Colon → Colon St → Carbon Market',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 6.0),
    _RouteData(code: '04H', title: 'Plaza Housing to Carbon',
      stops: 'Plaza Housing → JY Square/Lahug → UP Cebu → Escario St/Capitol → Osmena Blvd/Fuente → Jones Ave → Colon St → Carbon Market',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 7.0),
    _RouteData(code: '04I', title: 'Plaza Housing to Carbon via Busay',
      stops: 'Plaza Housing → Busay Rd → Lahug/Gorordo → Escario/Capitol → Fuente Osmeña Circle → Jones Ave → Carbon Market',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 7.5),
    _RouteData(code: '04L', title: 'Lahug to Ayala',
      stops: 'Camp Lapulapu/Lahug → Salinas Drive → IT Park/Cyberzone → Mabolo (Gorordo Ave) → Ayala Center Cebu',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 4.0),
    _RouteData(code: '04M', title: 'Lahug to Ayala via Escario',
      stops: 'Camp Lapulapu/Lahug → Escario St/Cebu Doctors → Capitol Site → Ayala Center Cebu',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 4.2),
    _RouteData(code: '06B', title: 'Guadalupe to Carbon',
      stops: 'Guadalupe (Leon Kilat) → Jakosalem St → Leon Kilat/Osmena → Colon St → Carbon Market',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 5.0),
    _RouteData(code: '06C', title: 'Guadalupe to Carbon via Urgello',
      stops: 'Guadalupe (Leon Kilat) → Urgello/SWU → L. Kilat St → Colon St → Carbon Market',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 5.2),
    _RouteData(code: '06G', title: 'Guadalupe to Tabo-an',
      stops: 'Guadalupe (Leon Kilat) → Colon St → Jones Ave → Tabo-an Market',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 4.2),
    _RouteData(code: '06H', title: 'Guadalupe to SM',
      stops: 'Guadalupe (Leon Kilat) → Fuente Osmeña Circle → Ayala Center Cebu → Mabolo (Gorordo) → SM City Cebu',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 5.8),
    _RouteData(code: '07B', title: 'Banawa to Carbon',
      stops: 'Banawa → Guadalupe (Leon Kilat) → Leon Kilat/Jakosalem → Colon St → Carbon Market',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 6.2),
    _RouteData(code: '08F', title: 'Alumnos to SM',
      stops: 'Alumnos/Tabada St → Fuente Osmeña Circle → Ayala Center Cebu → Mabolo (Gorordo) → SM City Cebu',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 4.2),
    _RouteData(code: '09C', title: 'Basak to Colon',
      stops: 'Basak San Nicolas → Pardo Church → Tabunok Area → Leon Kilat St → Jakosalem St → Colon St',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 5.5),
    _RouteData(code: '09F', title: 'Basak to Ibabao',
      stops: 'Basak San Nicolas → Pardo Church → Colon St → Jones Ave → Ibabao/North Reclamation',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 4.0),
    _RouteData(code: '09G', title: 'Basak to Colon via Guadalupe',
      stops: 'Basak San Nicolas → Labangon Church → Guadalupe (Leon Kilat) → Colon St',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 5.8),
    _RouteData(code: '10F', title: 'Bulacao to Colon',
      stops: 'Bulacao → Tabunok → Naga Junction → Leon Kilat St → Jakosalem/L. Kilat → Colon St',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 7.5),
    _RouteData(code: '10G', title: 'Pardo to Magallanes',
      stops: 'Pardo Church → Colon St → Jones Ave → Magallanes St',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 5.0),
    _RouteData(code: '10H', title: 'Bulacao to SM',
      stops: 'Bulacao → Tabunok → Leon Kilat/Colon → Fuente Osmeña Circle → Ayala Center Cebu → SM City Cebu',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 9.0),
    _RouteData(code: '10M', title: 'Bulacao to SM via Minglanilla',
      stops: 'Bulacao → Minglanilla Jct → Naga/Tabunok → Colon St → SM City Cebu',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 9.5),
    _RouteData(code: '11A', title: 'Inayawan to Colon',
      stops: 'Inayawan → Pardo Church → Basak San Nicolas → Guadalupe (Leon Kilat) → Jakosalem St → Colon St',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 6.8),
    _RouteData(code: '12D', title: 'Labangon to Colon',
      stops: 'Labangon Church → Guadalupe (Leon Kilat) → Leon Kilat St → Jakosalem St → Colon St',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 5.5),
    _RouteData(code: '12G', title: 'Labangon to SM',
      stops: 'Labangon Church → Guadalupe (Leon Kilat) → Fuente Osmeña Circle → Ayala Center Cebu → SM City Cebu',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 6.8),
    _RouteData(code: '12I', title: 'Labangon to SM via Pardo',
      stops: 'Labangon Church → Pardo Church → Colon St → Fuente Osmeña Circle → Ayala Center Cebu → SM City Cebu',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 7.2),
    _RouteData(code: '12L', title: 'Labangon to Ayala',
      stops: 'Labangon Church → Guadalupe (Leon Kilat) → Fuente Osmeña Circle → Ayala Center Cebu',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 5.2),
    _RouteData(code: '13B', title: 'Talamban to Carbon',
      stops: 'Talamban → Gorordo Ave/Lahug → IT Park/Cyberzone → Escario/Capitol → Fuente Osmeña Circle → Jones Ave → Colon St → Carbon Market',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 9.0),
    _RouteData(code: '13C', title: 'Talamban to Colon via Busay',
      stops: 'Talamban → Busay Rd → Lahug/Camp Lapulapu → Cebu Provincial Capitol → Fuente Osmeña Circle → Colon St',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 9.5),
    _RouteData(code: '13H', title: 'Pit-os to Mandaue',
      stops: 'Pit-os → Talamban → Cabancalan → Mantuyong → Mandaue City Hall',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 7.5),
    _RouteData(code: '14D', title: 'Ayala to Colon',
      stops: 'Ayala Center Cebu → Fuente Osmeña Circle → Sto. Rosario/Pelaez → Colon St',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 3.2),
    _RouteData(code: '17B', title: 'Apas to Carbon',
      stops: 'Apas/Nivel Hills → Lahug/Camp Lapulapu → Cebu Provincial Capitol → Fuente Osmeña Circle → Jones Ave → Colon St → Carbon Market',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 6.5),
    _RouteData(code: '17C', title: 'Apas to Carbon via Nivel Hills',
      stops: 'Apas → Nivel Hills → Lahug/Gorordo → Fuente Osmeña Circle → Carbon Market',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 6.8),
    _RouteData(code: '17D', title: 'Apas to Carbon via Gaisano Country',
      stops: 'Apas → Gaisano Country Mall → Fuente Osmeña Circle → Jones Ave → Carbon Market',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 7.0),
    _RouteData(code: '20A', title: 'Ayala to Mandaue',
      stops: 'Ayala Center Cebu → SM City Cebu → T. Padilla Extension → North Bus Terminal → Mandaue City Hall',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 5.0),
    _RouteData(code: '21A', title: 'Mandaue to Cathedral',
      stops: 'Mandaue City Hall → Mabolo (Gorordo) → Fuente Osmeña Circle → Colon St → Cebu Metropolitan Cathedral',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 6.2),
    _RouteData(code: '22A', title: 'Mandaue to Cathedral via Subangdaku',
      stops: 'Mandaue City Hall → Subangdaku → Jakosalem St → Colon St → Cebu Metropolitan Cathedral',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 6.5),
    _RouteData(code: '22D', title: 'Mandaue to Cathedral via Tipolo',
      stops: 'Mandaue City Hall → Tipolo → SM City Cebu → Ayala Center Cebu → Fuente Osmeña Circle → Cebu Metropolitan Cathedral',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 6.8),
    _RouteData(code: '22I', title: 'Mandaue to Gaisano Country Mall',
      stops: 'Mandaue City Hall → Subangdaku → Mabolo (Gorordo) → Ayala Center Cebu → Gaisano Country Mall',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 5.5),
    _RouteData(code: '23D', title: 'Parkmall to Opon',
      stops: 'Parkmall PUJ Terminal → Basak Mandaue → Mactan Bridge 1 → Pusok → Opon Public Market',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 4.2),
    _RouteData(code: '62B', title: 'Pit-os to Carbon',
      stops: 'Pit-os → Talamban → Lahug/Gorordo → IT Park/Cyberzone → Fuente Osmeña Circle → Jones Ave → Colon St → Carbon Market',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 10.0),
    _RouteData(code: 'MI-01A', title: 'Mactan to Punta Engano',
      stops: 'Mactan Shrine/Opon → Pusok → Maribago → Buyong → Punta Engano',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 5.5),
    _RouteData(code: 'MI-02B', title: 'Mandaue to Parkmall',
      stops: 'Mandaue City Hall → Subangdaku → Mactan Bridge 1 → Basak Mandaue → Parkmall PUJ Terminal',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 4.5),
    _RouteData(code: 'MI-03A', title: 'Cordova to Lapu-Lapu',
      stops: 'Cordova Town Hall → Pilipog → Gabi → Pajac → Lapu-Lapu City Hall',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 6.2),
    _RouteData(code: 'MI-03B', title: 'Mactan to Cordova',
      stops: 'Mactan/Opon → Pusok → Lapu-Lapu City Hall → Pajac → Gabi → Cordova Town Hall',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 5.8),
    _RouteData(code: 'MI-04A', title: 'Mactan to Tamiya',
      stops: 'Mactan Export Zone → Pusok → Ibo → Gun-ob → Tamiya',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 4.2),
    _RouteData(code: 'MI-05A', title: 'Mactan to Opon',
      stops: 'Mactan Export Zone → Pusok → Pajac → Opon Public Market',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 3.5),
    // Ceres Bus
    _RouteData(code: 'CB-01', title: 'Cebu City to Danao',
      stops: 'North Bus Terminal → Mandaue City → Consolacion → Liloan → Compostela → Danao City',
      vehicleType: 'Ceres Bus', baseFare: 13.00, distanceKm: 28.0),
    _RouteData(code: 'CB-02', title: 'Cebu City to Bogo',
      stops: 'North Bus Terminal → Mandaue City → Consolacion → Liloan → Danao City → Carmen → Sogod → Bogo City',
      vehicleType: 'Ceres Bus', baseFare: 13.00, distanceKm: 63.0),
    _RouteData(code: 'CB-03', title: 'Cebu City to Hagnaya',
      stops: 'North Bus Terminal → Mandaue City → Liloan → Danao City → Carmen → Bogo City → San Remigio → Hagnaya Port',
      vehicleType: 'Ceres Bus', baseFare: 13.00, distanceKm: 71.0),
    _RouteData(code: 'CB-04', title: 'Cebu City to Maya',
      stops: 'North Bus Terminal → Mandaue City → Consolacion → Danao City → Carmen → Bogo City → Medellin → Daanbantayan → Maya Port',
      vehicleType: 'Ceres Bus', baseFare: 13.00, distanceKm: 87.0),
    _RouteData(code: 'CB-05', title: 'Cebu City to Toledo',
      stops: 'South Bus Terminal → Talisay City Hall → Minglanilla → San Fernando → Pinamungajan → Toledo City',
      vehicleType: 'Ceres Bus', baseFare: 13.00, distanceKm: 35.0),
    _RouteData(code: 'CB-06', title: 'Cebu City to Moalboal',
      stops: 'South Bus Terminal → Talisay City Hall → Naga City → Carcar City → Barili → Dumanjug → Moalboal',
      vehicleType: 'Ceres Bus', baseFare: 13.00, distanceKm: 89.0),
    _RouteData(code: 'CB-07', title: 'Cebu City to Oslob',
      stops: 'South Bus Terminal → Talisay City Hall → Naga City → Carcar City → Sibonga → Argao → Dalaguete → Oslob',
      vehicleType: 'Ceres Bus', baseFare: 13.00, distanceKm: 108.0),
    _RouteData(code: 'CB-08', title: 'Cebu City to Dumaguete',
      stops: 'South Bus Terminal → Talisay City Hall → Carcar City → Argao → Oslob → Bato → Santander',
      vehicleType: 'Ceres Bus', baseFare: 13.00, distanceKm: 130.0),
    _RouteData(code: 'CB-09', title: 'Cebu City to Santander',
      stops: 'South Bus Terminal → Talisay City Hall → Naga City → Carcar City → Sibonga → Argao → Dalaguete → Boljoon → Oslob → Santander',
      vehicleType: 'Ceres Bus', baseFare: 13.00, distanceKm: 116.0),
    _RouteData(code: 'CB-10', title: 'Cebu City to Carcar',
      stops: 'South Bus Terminal → Talisay City Hall → Minglanilla → Naga City → San Fernando → Carcar City',
      vehicleType: 'Ceres Bus', baseFare: 13.00, distanceKm: 40.0),
    _RouteData(code: 'CB-11', title: 'Cebu City to Naga',
      stops: 'South Bus Terminal → Talisay City Hall → Minglanilla → Naga City',
      vehicleType: 'Ceres Bus', baseFare: 13.00, distanceKm: 22.0),
    _RouteData(code: 'CB-12', title: 'Cebu City to Talisay',
      stops: 'South Bus Terminal → Bulacao → Tabunok → Linao → Talisay City Hall',
      vehicleType: 'Ceres Bus', baseFare: 13.00, distanceKm: 12.0),
    // V-Hire
    _RouteData(code: 'VH-01', title: 'Cebu City to Talisay',
      stops: 'South Bus Terminal → Bulacao → Tabunok → Linao → Talisay City Hall',
      vehicleType: 'V-Hire', baseFare: 10.00, distanceKm: 12.0),
    _RouteData(code: 'VH-02', title: 'Cebu City to Carcar',
      stops: 'South Bus Terminal → Talisay City Hall → Minglanilla → Naga City → San Fernando → Carcar City',
      vehicleType: 'V-Hire', baseFare: 10.00, distanceKm: 40.0),
    _RouteData(code: 'VH-03', title: 'Cebu City to Naga',
      stops: 'South Bus Terminal → Bulacao → Talisay City Hall → Minglanilla → Naga City',
      vehicleType: 'V-Hire', baseFare: 10.00, distanceKm: 22.0),
    _RouteData(code: 'VH-04', title: 'Cebu City to Minglanilla',
      stops: 'South Bus Terminal → Bulacao → Tabunok → Talisay City Hall → Minglanilla',
      vehicleType: 'V-Hire', baseFare: 10.00, distanceKm: 16.0),
    _RouteData(code: 'VH-05', title: 'Cebu City to Consolacion',
      stops: 'North Bus Terminal → Mandaue City Hall → Alang-alang → Tayud → Consolacion',
      vehicleType: 'V-Hire', baseFare: 10.00, distanceKm: 14.0),
    _RouteData(code: 'VH-06', title: 'Cebu City to Liloan',
      stops: 'North Bus Terminal → Mandaue City Hall → Consolacion → Tayud → Liloan',
      vehicleType: 'V-Hire', baseFare: 10.00, distanceKm: 18.0),
    _RouteData(code: 'VH-07', title: 'Cebu City to Mandaue',
      stops: 'Colon St → Fuente Osmeña Circle → Ayala Center Cebu → Mabolo (Gorordo) → Subangdaku → Mandaue City Hall',
      vehicleType: 'V-Hire', baseFare: 10.00, distanceKm: 8.0),
    _RouteData(code: 'VH-08', title: 'Cebu City to Lapu-Lapu',
      stops: 'Colon St → Fuente Osmeña Circle → Ayala Center Cebu → Mabolo (Gorordo) → Mandaue City Hall → Mactan Bridge 1 → Pusok → Lapu-Lapu City Hall',
      vehicleType: 'V-Hire', baseFare: 10.00, distanceKm: 15.0),
    _RouteData(code: 'VH-09', title: 'Cebu City to Toledo',
      stops: 'South Bus Terminal → Talisay City Hall → Minglanilla → San Fernando → Pinamungajan → Toledo City',
      vehicleType: 'V-Hire', baseFare: 10.00, distanceKm: 35.0),
    _RouteData(code: 'VH-10', title: 'Mandaue to Lapu-Lapu',
      stops: 'Mandaue City Hall → Marcelo Fernan Bridge → Basak Mandaue → Pusok → Lapu-Lapu City Hall',
      vehicleType: 'V-Hire', baseFare: 10.00, distanceKm: 10.0),
  ];

  // ── Nearby routes from GPS coords in route_data ───────────────────────────
  // When searching, also show routes that pass within 1 km of any stop
  // matching the typed destination name (geocoded from route_data stops).
  List<String> _nearbyRouteCodes = [];

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
  }

  void _onSearchChanged() {
    setState(() {
      _nearbyRouteCodes = _computeNearbyRouteCodes();
    });
  }

  /// Look up the query in route_data stop names (GPS coords) and return
  /// route codes whose stops come within 1 km of the matched stop location.
  List<String> _computeNearbyRouteCodes() {
    final query = _searchController.text.trim().toLowerCase();
    if (query.length < 2) return [];

    // Find matching stops in the GPS-backed route_data
    final matchedPoints = <_LatLng>[];
    for (final r in cebuRoutes) {
      for (final s in r.stops) {
        if (s.name.toLowerCase().contains(query)) {
          matchedPoints.add(_LatLng(s.lat, s.lng));
        }
      }
    }
    if (matchedPoints.isEmpty) return [];

    // For each cebuRoute, check if ANY stop is within 1 km of ANY matched point
    final codes = <String>[];
    for (final r in cebuRoutes) {
      for (final stop in r.stops) {
        bool found = false;
        for (final pt in matchedPoints) {
          final dist = Geolocator.distanceBetween(
              stop.lat, stop.lng, pt.lat, pt.lng);
          if (dist <= 1000) {
            found = true;
            break;
          }
        }
        if (found) {
          codes.add(r.code);
          break;
        }
      }
    }
    return codes;
  }

  List<_RouteData> get _filtered {
    final query = _searchController.text.trim().toLowerCase();
    if (query.isEmpty) return _routes;

    final textMatches = _routes.where((r) {
      return r.title.toLowerCase().contains(query) ||
          r.code.toLowerCase().contains(query) ||
          r.stops.toLowerCase().contains(query) ||
          r.vehicleType.toLowerCase().contains(query);
    }).toList();

    // Merge in nearby routes not already in text matches
    final textCodes = textMatches.map((r) => r.code).toSet();
    final nearbyExtras = _nearbyRouteCodes
        .where((code) => !textCodes.contains(code))
        .map((code) =>
            _routes.firstWhere((r) => r.code == code,
                orElse: () => _routes.first))
        .where((r) => !textCodes.contains(r.code))
        .toList();

    return [...textMatches, ...nearbyExtras];
  }

  // ── Fare calculation ──────────────────────────────────────────────────────

  /// Traditional jeepney fare
  double _traditionalFare(_RouteData route) {
    double fare = 13.00;
    if (route.distanceKm > 4) fare += (route.distanceKm - 4) * 1.60;
    if (_selectedPrivilege != null) fare *= 0.80;
    return fare;
  }

  /// Modern jeepney fare
  double _modernFare(_RouteData route) {
    double fare = 14.00;
    if (route.distanceKm > 4) fare += (route.distanceKm - 4) * 1.80;
    if (_selectedPrivilege != null) fare *= 0.80;
    return fare;
  }

  double _computeFare(_RouteData route) {
    double ratePerKm;
    switch (route.vehicleType) {
      case 'Ceres Bus':
        ratePerKm = 2.20;
        break;
      case 'V-Hire':
        ratePerKm = 1.50;
        break;
      default:
        ratePerKm = 1.80;
    }
    double fare = route.baseFare;
    if (route.distanceKm > 4) {
      fare += (route.distanceKm - 4) * ratePerKm;
    }
    if (_selectedPrivilege != null) fare *= 0.80;
    return fare;
  }

  bool get _isJeepney => true; // determined per route in card

  @override
  void dispose() {
    _searchController.removeListener(_onSearchChanged);
    _searchController.dispose();
    super.dispose();
  }

  void _selectPrivilege(String privilege) {
    setState(() {
      _selectedPrivilege =
          _selectedPrivilege == privilege ? null : privilege;
    });
  }

  void _onRouteSelected(String code) {
    HapticFeedback.lightImpact();
    setState(() {
      _selectedRouteCode = _selectedRouteCode == code ? null : code;
    });
  }

  void _proceedToRoute() {
    if (_selectedRouteCode == null) return;
    final selected =
        _routes.firstWhere((r) => r.code == _selectedRouteCode);
    final cebuRoute = cebuRoutes.firstWhere(
      (r) => r.code == selected.code,
      orElse: () => cebuRoutes.first,
    );
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => RouteDetailPage(route: cebuRoute)),
    );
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
                        hintText: 'Search route, stop or destination...',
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

                    const Text(
                      'SELECT PRIVILEGE (optional)',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: Colors.black45,
                        letterSpacing: 1.1,
                      ),
                    ),
                    const SizedBox(height: 8),

                    Row(
                      children: [
                        _buildPrivilegeFilter('Student', '🎓'),
                        const SizedBox(width: 8),
                        _buildPrivilegeFilter('PWD', '♿'),
                        const SizedBox(width: 8),
                        _buildPrivilegeFilter('Senior', '👴'),
                        const Spacer(),
                        if (_selectedPrivilege != null)
                          GestureDetector(
                            onTap: () =>
                                setState(() => _selectedPrivilege = null),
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

                    if (_selectedPrivilege != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE8F5E9),
                            borderRadius: BorderRadius.circular(10),
                            border:
                                Border.all(color: Colors.green.shade200),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.discount_outlined,
                                  size: 16, color: Colors.green),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  '20% discount applied for $_selectedPrivilege (RA 9994 / RA 10754)',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: Colors.green,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                    const SizedBox(height: 20),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          _searchController.text.isEmpty
                              ? 'ALL ROUTES (${_routes.length})'
                              : 'RESULTS (${filtered.length})',
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                            letterSpacing: 1.2,
                          ),
                        ),
                        if (_selectedRouteCode != null)
                          GestureDetector(
                            onTap: () =>
                                setState(() => _selectedRouteCode = null),
                            child: const Text(
                              'Deselect',
                              style: TextStyle(
                                fontSize: 12,
                                color: Color(0xFF1E5CB3),
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                      ],
                    ),

                    const SizedBox(height: 12),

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
                                .map((route) => _RouteCard(
                                      route: route,
                                      isSelected:
                                          _selectedRouteCode == route.code,
                                      traditionalFare:
                                          _traditionalFare(route),
                                      modernFare: _modernFare(route),
                                      fare: _computeFare(route),
                                      hasPrivilege: _selectedPrivilege != null,
                                      privilege: _selectedPrivilege,
                                      onTap: () =>
                                          _onRouteSelected(route.code),
                                    ))
                                .toList(),
                          ),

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
            label: const Text(
              'Go to Route',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  Widget _buildPrivilegeFilter(String label, String emoji) {
    final isSelected = _selectedPrivilege == label;
    return GestureDetector(
      onTap: () => _selectPrivilege(label),
      child: Container(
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
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: isSelected ? Colors.white : const Color(0xFFB8860B),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNavBar(BuildContext context) {
    final items = [
      _NavItem(icon: Icons.home_rounded),
      _NavItem(icon: Icons.search_rounded),
      _NavItem(icon: Icons.credit_card_rounded),
      _NavItem(icon: Icons.person_rounded),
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
              if (index == 1) return;
              if (index == 2)
                Navigator.pushReplacementNamed(context, '/schedule');
              if (index == 3)
                Navigator.pushReplacementNamed(context, '/profile');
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

// ── Route Card ────────────────────────────────────────────────────────────────

class _RouteCard extends StatelessWidget {
  final _RouteData route;
  final bool isSelected;
  final double traditionalFare;
  final double modernFare;
  final double fare;
  final bool hasPrivilege;
  final String? privilege;
  final VoidCallback onTap;

  const _RouteCard({
    required this.route,
    required this.isSelected,
    required this.traditionalFare,
    required this.modernFare,
    required this.fare,
    required this.hasPrivilege,
    required this.privilege,
    required this.onTap,
  });

  bool get _isJeepney => route.vehicleType == 'Jeepney';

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

  IconData get _vehicleIcon {
    switch (route.vehicleType) {
      case 'Ceres Bus':
        return Icons.directions_bus_filled;
      case 'V-Hire':
        return Icons.airport_shuttle;
      default:
        return Icons.directions_bus;
    }
  }

  @override
  Widget build(BuildContext context) {
    final stopList = route.stops.split(' → ');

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
            color: isSelected ? const Color(0xFF1E5CB3) : Colors.amber.shade200,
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
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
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
                  child: Text(
                    route.code,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: isSelected ? Colors.white : Colors.black87,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: _vehicleColor.withAlpha(25),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      Icon(_vehicleIcon, size: 12, color: _vehicleColor),
                      const SizedBox(width: 4),
                      Text(
                        route.vehicleType,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: _vehicleColor,
                        ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                if (isSelected)
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Color(0xFF1E5CB3),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.check, size: 14, color: Colors.white),
                  ),
              ],
            ),

            const SizedBox(height: 10),

            Text(
              route.title,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: isSelected ? const Color(0xFF1E5CB3) : Colors.black87,
              ),
            ),

            const SizedBox(height: 10),

            _buildStopsTimeline(stopList),

            const SizedBox(height: 12),

            // ── Dual fare for Jeepney ─────────────────────────────────────
            if (_isJeepney)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: hasPrivilege
                      ? Colors.green.shade50
                      : const Color(0xFFFFF9C4),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: hasPrivilege
                        ? Colors.green.shade200
                        : Colors.amber.shade200,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      hasPrivilege
                          ? Icons.discount_outlined
                          : Icons.payments_outlined,
                      size: 16,
                      color: hasPrivilege
                          ? Colors.green.shade700
                          : const Color(0xFFB8860B),
                    ),
                    const SizedBox(width: 8),
                    // Traditional
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Traditional',
                            style: TextStyle(fontSize: 9, color: Colors.black38)),
                        Text(
                          '₱${traditionalFare.toStringAsFixed(2)}',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: hasPrivilege
                                ? Colors.green.shade700
                                : const Color(0xFFB8860B),
                          ),
                        ),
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
                            style: TextStyle(fontSize: 9, color: Colors.black38)),
                        Text(
                          '₱${modernFare.toStringAsFixed(2)}',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: hasPrivilege
                                ? Colors.green.shade700
                                : const Color(0xFF1E5CB3),
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    if (hasPrivilege)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.green.shade100,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          '$privilege • 20% off',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: Colors.green.shade700,
                          ),
                        ),
                      ),
                  ],
                ),
              )
            else
              // Single fare for Ceres Bus / V-Hire
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: hasPrivilege
                      ? Colors.green.shade50
                      : const Color(0xFFFFF9C4),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: hasPrivilege
                        ? Colors.green.shade200
                        : Colors.amber.shade200,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      hasPrivilege
                          ? Icons.discount_outlined
                          : Icons.payments_outlined,
                      size: 16,
                      color: hasPrivilege
                          ? Colors.green.shade700
                          : const Color(0xFFB8860B),
                    ),
                    const SizedBox(width: 8),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Estimated Fare',
                          style: TextStyle(
                            fontSize: 10,
                            color: hasPrivilege
                                ? Colors.green.shade600
                                : Colors.black45,
                          ),
                        ),
                        Text(
                          '₱${fare.toStringAsFixed(2)}',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: hasPrivilege
                                ? Colors.green.shade700
                                : const Color(0xFFB8860B),
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    if (hasPrivilege)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.green.shade100,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          '$privilege • 20% off',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: Colors.green.shade700,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildStopsTimeline(List<String> stops) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(stops.length, (index) {
        final isFirst = index == 0;
        final isLast = index == stops.length - 1;
        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 20,
              child: Column(
                children: [
                  if (!isFirst)
                    Container(
                        width: 2, height: 6, color: Colors.amber.shade300),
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
                      border: (isFirst || isLast)
                          ? Border.all(color: Colors.white, width: 1.5)
                          : null,
                    ),
                  ),
                  if (!isLast)
                    Container(
                        width: 2, height: 6, color: Colors.amber.shade300),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 4),
                child: Text(
                  stops[index],
                  style: TextStyle(
                    fontSize: isFirst || isLast ? 13 : 12,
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
              ),
            ),
          ],
        );
      }),
    );
  }
}

// ── Data Models ───────────────────────────────────────────────────────────────

class _RouteData {
  final String code;
  final String title;
  final String stops;
  final String vehicleType;
  final double baseFare;
  final double distanceKm;

  const _RouteData({
    required this.code,
    required this.title,
    required this.stops,
    required this.vehicleType,
    required this.baseFare,
    required this.distanceKm,
  });
}

class _NavItem {
  final IconData icon;
  const _NavItem({required this.icon});
}

class _LatLng {
  final double lat, lng;
  const _LatLng(this.lat, this.lng);
}