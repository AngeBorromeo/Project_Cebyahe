import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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

  final List<_RouteData> _routes = [
    // ── JEEPNEY ROUTES ──────────────────────────────────────────
    _RouteData(
      code: '01C', title: 'Private to Colon',
      stops: 'Private → Urgello → Jakosalem → Colon',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 3.0,
    ),
    _RouteData(
      code: '01K', title: 'Urgello to Parkmall',
      stops: 'Urgello → Fuente Osmeña → Ayala → SM City → Parkmall',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 6.5,
    ),
    _RouteData(
      code: '02B', title: 'South Bus Terminal to Colon',
      stops: 'South Bus Terminal → Talisay Border → Tabunok → Naga → Carcar → Barili → Dumanjug',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 5.0,
    ),
    _RouteData(
      code: '03A', title: 'Mabolo to Carbon',
      stops: 'Mabolo → Ayala → Fuente Osmeña → Colon → Carbon',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 4.5,
    ),
    _RouteData(
      code: '03B', title: 'Mabolo to Carbon',
      stops: 'Mabolo → SM City → Fuente Osmeña → Colon → Carbon',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 4.5,
    ),
    _RouteData(
      code: '03L', title: 'Mabolo to Carbon',
      stops: 'Mabolo → Lahug → Fuente Osmeña → Colon → Carbon',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 4.5,
    ),
    _RouteData(
      code: '03Q', title: 'Ayala to SM',
      stops: 'Ayala Center → Mabolo → IT Park → SM City Cebu',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 3.5,
    ),
    _RouteData(
      code: '04B', title: 'Lahug to Carbon',
      stops: 'Lahug → Fuente Osmeña → Pelaez → Jones → Carbon',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 5.5,
    ),
    _RouteData(
      code: '04H', title: 'Plaza Housing to Carbon',
      stops: 'Plaza Housing → Lahug → Capitol → Fuente Osmeña → Colon → Carbon',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 6.0,
    ),
    _RouteData(
      code: '04I', title: 'Plaza Housing to Carbon',
      stops: 'Plaza Housing → Busay → Lahug → Fuente Osmeña → Carbon',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 6.0,
    ),
    _RouteData(
      code: '04L', title: 'Lahug to Ayala',
      stops: 'Lahug → IT Park → Mabolo → Ayala Center',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 4.0,
    ),
    _RouteData(
      code: '04M', title: 'Lahug to Ayala',
      stops: 'Lahug → Capitol Site → Escario → Ayala Center',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 4.0,
    ),
    _RouteData(
      code: '06B', title: 'Guadalupe to Carbon',
      stops: 'Guadalupe → Jakosalem → Leon Kilat → Colon → Carbon',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 5.0,
    ),
    _RouteData(
      code: '06C', title: 'Guadalupe to Carbon',
      stops: 'Guadalupe → Urgello → Colon → Carbon',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 5.0,
    ),
    _RouteData(
      code: '06G', title: 'Guadalupe to Tabo-an',
      stops: 'Guadalupe → Colon → Jones → Tabo-an Market',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 4.5,
    ),
    _RouteData(
      code: '06H', title: 'Guadalupe to SM',
      stops: 'Guadalupe → Fuente Osmeña → Ayala → Mabolo → SM City Cebu',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 5.5,
    ),
    _RouteData(
      code: '07B', title: 'Banawa to Carbon',
      stops: 'Banawa → Guadalupe → Leon Kilat → Colon → Carbon',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 6.0,
    ),
    _RouteData(
      code: '08F', title: 'Alumnos to SM',
      stops: 'Alumnos → Fuente Osmeña → Ayala → Mabolo → SM City Cebu',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 4.0,
    ),
    _RouteData(
      code: '09C', title: 'Basak to Colon',
      stops: 'Basak → Pardo → Tabunok → Leon Kilat → Jakosalem → Colon',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 5.5,
    ),
    _RouteData(
      code: '09F', title: 'Basak to Ibabao',
      stops: 'Basak → Pardo → Colon → Jones → Ibabao',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 4.0,
    ),
    _RouteData(
      code: '09G', title: 'Basak to Colon',
      stops: 'Basak → Labangon → Guadalupe → Colon',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 5.5,
    ),
    _RouteData(
      code: '10F', title: 'Bulacao to Colon',
      stops: 'Bulacao → Talisay → Tabunok → Naga → Leon Kilat → Colon',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 7.0,
    ),
    _RouteData(
      code: '10G', title: 'Pardo to Magallanes',
      stops: 'Pardo → Colon → Jones → Magallanes Street',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 5.0,
    ),
    _RouteData(
      code: '10H', title: 'Bulacao to SM',
      stops: 'Bulacao → Talisay → Tabunok → Colon → Fuente → Ayala → SM City',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 8.0,
    ),
    _RouteData(
      code: '10M', title: 'Bulacao to SM',
      stops: 'Bulacao → Minglanilla → Talisay → Naga → Colon → SM City',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 8.0,
    ),
    _RouteData(
      code: '11A', title: 'Inayawan to Colon',
      stops: 'Inayawan → Pardo → Basak → Guadalupe → Jakosalem → Colon',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 6.5,
    ),
    _RouteData(
      code: '12D', title: 'Labangon to Colon',
      stops: 'Labangon → Guadalupe → Leon Kilat → Jakosalem → Colon',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 5.5,
    ),
    _RouteData(
      code: '12G', title: 'Labangon to SM',
      stops: 'Labangon → Guadalupe → Fuente Osmeña → Ayala → SM City Cebu',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 6.5,
    ),
    _RouteData(
      code: '12I', title: 'Labangon to SM',
      stops: 'Labangon → Pardo → Colon → Fuente Osmeña → Ayala → SM City',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 6.5,
    ),
    _RouteData(
      code: '12L', title: 'Labangon to Ayala',
      stops: 'Labangon → Guadalupe → Fuente Osmeña → Ayala Center',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 5.0,
    ),
    _RouteData(
      code: '13B', title: 'Talamban to Carbon',
      stops: 'Talamban → Lahug → IT Park → Fuente Osmeña → Colon → Carbon',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 8.5,
    ),
    _RouteData(
      code: '13C', title: 'Talamban to Colon',
      stops: 'Talamban → Busay → Lahug → Capitol → Fuente Osmeña → Colon',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 9.0,
    ),
    _RouteData(
      code: '13H', title: 'Pit-os to Mandaue',
      stops: 'Pit-os → Talamban → Cabancalan → Mantuyong → Mandaue City',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 7.5,
    ),
    _RouteData(
      code: '14D', title: 'Ayala to Colon',
      stops: 'Ayala Center → Fuente Osmeña → Pelaez → Colon Street',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 3.0,
    ),
    _RouteData(
      code: '17B', title: 'Apas to Carbon',
      stops: 'Apas → Lahug → Capitol → Fuente Osmeña → Colon → Carbon',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 6.0,
    ),
    _RouteData(
      code: '17C', title: 'Apas to Carbon',
      stops: 'Apas → Nivel Hills → Lahug → Fuente Osmeña → Carbon',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 6.0,
    ),
    _RouteData(
      code: '17D', title: 'Apas to Carbon',
      stops: 'Apas → Gaisano Country Mall → Banilad → Fuente → Carbon',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 6.0,
    ),
    _RouteData(
      code: '20A', title: 'Ayala to Mandaue',
      stops: 'Ayala Center → SM City → IT Park → Mabolo → Mandaue City',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 5.0,
    ),
    _RouteData(
      code: '21A', title: 'Mandaue to Cathedral',
      stops: 'Mandaue City → Mabolo → Fuente Osmeña → Colon → Cathedral',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 6.0,
    ),
    _RouteData(
      code: '22A', title: 'Mandaue to Cathedral',
      stops: 'Mandaue → Subangdaku → Jakosalem → Colon → Cathedral',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 6.0,
    ),
    _RouteData(
      code: '22D', title: 'Mandaue to Cathedral',
      stops: 'Mandaue → Tipolo → SM City → Ayala → Fuente → Cathedral',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 6.0,
    ),
    _RouteData(
      code: '22I', title: 'Mandaue to Gaisano Country Mall',
      stops: 'Mandaue City → Subangdaku → Mabolo → Ayala → Banilad → Gaisano Country Mall',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 5.5,
    ),
    _RouteData(
      code: '23D', title: 'Parkmall to Opon',
      stops: 'Parkmall → Basak Mandaue → Mactan Bridge → Pusok → Opon',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 4.0,
    ),
    _RouteData(
      code: '62B', title: 'Pit-os to Carbon',
      stops: 'Pit-os → Talamban → Lahug → Fuente Osmeña → Colon → Carbon',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 9.0,
    ),
    _RouteData(
      code: 'MI-01A', title: 'Mactan to Punta Engano',
      stops: 'Mactan → Pusok → Maribago → Buyong → Punta Engano',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 5.0,
    ),
    _RouteData(
      code: 'MI-02B', title: 'Mandaue to Parkmall',
      stops: 'Mandaue City Hall → Subangdaku → Mactan Bridge → Basak → Parkmall',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 4.5,
    ),
    _RouteData(
      code: 'MI-03A', title: 'Cordova to Lapu-lapu',
      stops: 'Cordova → Pilipog → Gabi → Pajac → Lapu-Lapu City Hall',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 6.0,
    ),
    _RouteData(
      code: 'MI-03B', title: 'Mactan to Cordova',
      stops: 'Mactan → Pusok → Lapu-Lapu → Pajac → Gabi → Cordova',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 5.5,
    ),
    _RouteData(
      code: 'MI-04A', title: 'Mactan to Tamiya',
      stops: 'Mactan → Pusok → Ibo → Gun-ob → Tamiya',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 4.0,
    ),
    _RouteData(
      code: 'MI-05A', title: 'Mactan to Opon',
      stops: 'Mactan Export Zone → Pusok → Pajac → Opon Public Market',
      vehicleType: 'Jeepney', baseFare: 13.00, distanceKm: 3.5,
    ),

    // ── CERES BUS ROUTES ─────────────────────────────────────────
    _RouteData(
      code: 'CB-01', title: 'Cebu City to Danao',
      stops: 'North Terminal → Mandaue → Consolacion → Liloan → Compostela → Danao',
      vehicleType: 'Ceres Bus', baseFare: 13.00, distanceKm: 28.0,
    ),
    _RouteData(
      code: 'CB-02', title: 'Cebu City to Bogo',
      stops: 'North Terminal → Mandaue → Consolacion → Liloan → Danao → Carmen → Sogod → Bogo',
      vehicleType: 'Ceres Bus', baseFare: 13.00, distanceKm: 63.0,
    ),
    _RouteData(
      code: 'CB-03', title: 'Cebu City to Hagnaya',
      stops: 'North Terminal → Mandaue → Liloan → Danao → Carmen → Bogo → San Remigio → Hagnaya',
      vehicleType: 'Ceres Bus', baseFare: 13.00, distanceKm: 71.0,
    ),
    _RouteData(
      code: 'CB-04', title: 'Cebu City to Maya',
      stops: 'North Terminal → Mandaue → Consolacion → Danao → Carmen → Bogo → Medellin → Daanbantayan → Maya',
      vehicleType: 'Ceres Bus', baseFare: 13.00, distanceKm: 87.0,
    ),
    _RouteData(
      code: 'CB-05', title: 'Cebu City to Toledo',
      stops: 'South Terminal → Talisay → Minglanilla → San Fernando → Pinamungajan → Toledo',
      vehicleType: 'Ceres Bus', baseFare: 13.00, distanceKm: 35.0,
    ),
    _RouteData(
      code: 'CB-06', title: 'Cebu City to Moalboal',
      stops: 'South Terminal → Talisay → Naga → Carcar → Barili → Dumanjug → Moalboal',
      vehicleType: 'Ceres Bus', baseFare: 13.00, distanceKm: 89.0,
    ),
    _RouteData(
      code: 'CB-07', title: 'Cebu City to Oslob',
      stops: 'South Terminal → Talisay → Naga → Carcar → Sibonga → Argao → Dalaguete → Oslob',
      vehicleType: 'Ceres Bus', baseFare: 13.00, distanceKm: 108.0,
    ),
    _RouteData(
      code: 'CB-08', title: 'Cebu City to Dumaguete',
      stops: 'South Terminal → Talisay → Carcar → Argao → Oslob → Bato → Santander (ferry to Dumaguete)',
      vehicleType: 'Ceres Bus', baseFare: 13.00, distanceKm: 130.0,
    ),
    _RouteData(
      code: 'CB-09', title: 'Cebu City to Santander',
      stops: 'South Terminal → Talisay → Naga → Carcar → Sibonga → Argao → Dalaguete → Boljoon → Oslob → Santander',
      vehicleType: 'Ceres Bus', baseFare: 13.00, distanceKm: 116.0,
    ),
    _RouteData(
      code: 'CB-10', title: 'Cebu City to Carcar',
      stops: 'South Terminal → Talisay → Minglanilla → Naga → San Fernando → Carcar',
      vehicleType: 'Ceres Bus', baseFare: 13.00, distanceKm: 40.0,
    ),
    _RouteData(
      code: 'CB-11', title: 'Cebu City to Naga',
      stops: 'South Terminal → Talisay → Minglanilla → Naga City',
      vehicleType: 'Ceres Bus', baseFare: 13.00, distanceKm: 22.0,
    ),
    _RouteData(
      code: 'CB-12', title: 'Cebu City to Talisay',
      stops: 'South Terminal → Bulacao → Tabunok → Talisay City Hall',
      vehicleType: 'Ceres Bus', baseFare: 13.00, distanceKm: 12.0,
    ),

    // ── V-HIRE ROUTES ─────────────────────────────────────────────
    _RouteData(
      code: 'VH-01', title: 'Cebu City to Talisay',
      stops: 'South Terminal → Bulacao → Tabunok → Linao → Talisay City Hall',
      vehicleType: 'V-Hire', baseFare: 10.00, distanceKm: 12.0,
    ),
    _RouteData(
      code: 'VH-02', title: 'Cebu City to Carcar',
      stops: 'South Terminal → Talisay → Minglanilla → Naga → San Fernando → Carcar',
      vehicleType: 'V-Hire', baseFare: 10.00, distanceKm: 40.0,
    ),
    _RouteData(
      code: 'VH-03', title: 'Cebu City to Naga',
      stops: 'South Terminal → Bulacao → Talisay → Minglanilla → Naga City',
      vehicleType: 'V-Hire', baseFare: 10.00, distanceKm: 22.0,
    ),
    _RouteData(
      code: 'VH-04', title: 'Cebu City to Minglanilla',
      stops: 'South Terminal → Bulacao → Tabunok → Talisay → Minglanilla',
      vehicleType: 'V-Hire', baseFare: 10.00, distanceKm: 16.0,
    ),
    _RouteData(
      code: 'VH-05', title: 'Cebu City to Consolacion',
      stops: 'North Terminal → Mandaue → Alang-alang → Tayud → Consolacion',
      vehicleType: 'V-Hire', baseFare: 10.00, distanceKm: 14.0,
    ),
    _RouteData(
      code: 'VH-06', title: 'Cebu City to Liloan',
      stops: 'North Terminal → Mandaue → Consolacion → Tayud → Liloan',
      vehicleType: 'V-Hire', baseFare: 10.00, distanceKm: 18.0,
    ),
    _RouteData(
      code: 'VH-07', title: 'Cebu City to Mandaue',
      stops: 'Colon → Fuente Osmeña → Ayala → SM City → Subangdaku → Mandaue City',
      vehicleType: 'V-Hire', baseFare: 10.00, distanceKm: 8.0,
    ),
    _RouteData(
      code: 'VH-08', title: 'Cebu City to Lapu-Lapu',
      stops: 'Colon → Fuente → Ayala → Mabolo → Mandaue → Mactan Bridge → Pusok → Lapu-Lapu',
      vehicleType: 'V-Hire', baseFare: 10.00, distanceKm: 15.0,
    ),
    _RouteData(
      code: 'VH-09', title: 'Cebu City to Toledo',
      stops: 'South Terminal → Talisay → Minglanilla → San Fernando → Pinamungajan → Toledo',
      vehicleType: 'V-Hire', baseFare: 10.00, distanceKm: 35.0,
    ),
    _RouteData(
      code: 'VH-10', title: 'Mandaue to Lapu-Lapu',
      stops: 'Mandaue City → Marcelo Fernan Bridge → Basak → Pusok → Lapu-Lapu City',
      vehicleType: 'V-Hire', baseFare: 10.00, distanceKm: 10.0,
    ),
  ];

  List<_RouteData> get _filtered {
    final query = _searchController.text.toLowerCase();
    return _routes.where((r) {
      return query.isEmpty ||
          r.title.toLowerCase().contains(query) ||
          r.code.toLowerCase().contains(query) ||
          r.stops.toLowerCase().contains(query) ||
          r.vehicleType.toLowerCase().contains(query);
    }).toList();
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
    if (_selectedPrivilege != null) {
      fare = fare * 0.80;
    }
    return fare;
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
      MaterialPageRoute(
        builder: (_) => RouteDetailPage(route: cebuRoute),
      ),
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
                padding:
                    const EdgeInsets.symmetric(horizontal: 20),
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
                      style: TextStyle(
                          fontSize: 13, color: Colors.black54),
                    ),

                    const SizedBox(height: 20),

                    // Search Bar
                    TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText:
                            'Search route, stop or destination...',
                        hintStyle: const TextStyle(
                            color: Colors.black38),
                        prefixIcon: const Icon(
                            Icons.search_rounded,
                            color: Color(0xFFB8860B)),
                        suffixIcon:
                            _searchController.text.isNotEmpty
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
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 14),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide(
                              color: Colors.amber.shade200),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: BorderSide(
                              color: Colors.amber.shade200),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(30),
                          borderSide: const BorderSide(
                              color: Color(0xFF1E5CB3)),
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
                            onTap: () => setState(
                                () => _selectedPrivilege = null),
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
                            borderRadius:
                                BorderRadius.circular(10),
                            border: Border.all(
                                color: Colors.green.shade200),
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                  Icons.discount_outlined,
                                  size: 16,
                                  color: Colors.green),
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
                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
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
                            onTap: () => setState(
                                () => _selectedRouteCode = null),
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
                              padding:
                                  const EdgeInsets.only(top: 40),
                              child: Column(
                                children: [
                                  Icon(
                                      Icons.search_off_rounded,
                                      size: 60,
                                      color:
                                          Colors.amber.shade200),
                                  const SizedBox(height: 12),
                                  const Text(
                                    'No routes found',
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.black45,
                                      fontWeight:
                                          FontWeight.w500,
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
                                          _selectedRouteCode ==
                                              route.code,
                                      fare: _computeFare(route),
                                      hasPrivilege:
                                          _selectedPrivilege !=
                                              null,
                                      privilege:
                                          _selectedPrivilege,
                                      onTap: () =>
                                          _onRouteSelected(
                                              route.code),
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
              style: TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 15),
            ),
          ),
        ),
      ),
      floatingActionButtonLocation:
          FloatingActionButtonLocation.centerFloat,
    );
  }

  Widget _buildPrivilegeFilter(String label, String emoji) {
    final isSelected = _selectedPrivilege == label;
    return GestureDetector(
      onTap: () => _selectPrivilege(label),
      child: Container(
        padding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFFB8860B)
              : Colors.white,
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
                color: isSelected
                    ? Colors.white
                    : const Color(0xFFB8860B),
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
              if (index == 0)
                Navigator.pushReplacementNamed(context, '/home');
              if (index == 1) return;
              if (index == 2)
                Navigator.pushReplacementNamed(
                    context, '/schedule');
              if (index == 3)
                Navigator.pushReplacementNamed(
                    context, '/profile');
            },
            child: Icon(
              items[index].icon,
              size: 28,
              color:
                  isActive ? const Color(0xFFB8860B) : Colors.black38,
            ),
          );
        }),
      ),
    );
  }
}

// ─── Route Card — no AnimatedContainer, no AnimatedOpacity ───────────────────

class _RouteCard extends StatelessWidget {
  final _RouteData route;
  final bool isSelected;
  final double fare;
  final bool hasPrivilege;
  final String? privilege;
  final VoidCallback onTap;

  const _RouteCard({
    required this.route,
    required this.isSelected,
    required this.fare,
    required this.hasPrivilege,
    required this.privilege,
    required this.onTap,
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
      // Plain Container — no AnimatedContainer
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
          // Removed heavy boxShadow — use simple one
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
                  child: Text(
                    route.code,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: isSelected
                          ? Colors.white
                          : Colors.black87,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: _vehicleColor.withAlpha(25),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      Icon(_vehicleIcon,
                          size: 12, color: _vehicleColor),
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
                // Plain conditional — no AnimatedOpacity
                if (isSelected)
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Color(0xFF1E5CB3),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.check,
                        size: 14, color: Colors.white),
                  ),
              ],
            ),

            const SizedBox(height: 10),

            Text(
              route.title,
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: isSelected
                    ? const Color(0xFF1E5CB3)
                    : Colors.black87,
              ),
            ),

            const SizedBox(height: 10),

            _buildStopsTimeline(stopList),

            const SizedBox(height: 12),

            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 12, vertical: 8),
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
                        width: 2,
                        height: 6,
                        color: Colors.amber.shade300),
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
                          ? Border.all(
                              color: Colors.white, width: 1.5)
                          : null,
                    ),
                  ),
                  if (!isLast)
                    Container(
                        width: 2,
                        height: 6,
                        color: Colors.amber.shade300),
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

// ─── Data Models ──────────────────────────────────────────────────────────────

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