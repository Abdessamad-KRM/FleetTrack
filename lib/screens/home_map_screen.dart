import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';

class HomeMapScreen extends StatefulWidget {
  const HomeMapScreen({super.key});

  @override
  State<HomeMapScreen> createState() => _HomeMapScreenState();
}

class _HomeMapScreenState extends State<HomeMapScreen> with SingleTickerProviderStateMixin {
  final MapController _mapController = MapController();
  LatLng _currentLocation = const LatLng(33.5731, -7.5898); // Casablanca roughly initial
  bool _isFollowingUser = true; // Par défaut, on centre sur l'utilisateur
  bool _isLoadingLocation = true;
  StreamSubscription<Position>? _positionStreamSubscription;

  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
    
    _pulseAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );

    _initLocation();
  }

  Future<void> _initLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      // Les services de localisation ne sont pas activés
      setState(() => _isLoadingLocation = false);
      return;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        setState(() => _isLoadingLocation = false);
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      setState(() => _isLoadingLocation = false);
      return;
    }

    // Récupérer la première position rapidement
    Position initialPosition = await Geolocator.getCurrentPosition();
    setState(() {
      _currentLocation = LatLng(initialPosition.latitude, initialPosition.longitude);
      _isLoadingLocation = false;
    });
    _mapController.move(_currentLocation, 16.0);

    // Écouter les changements en continu
    _positionStreamSubscription = Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.bestForNavigation,
        distanceFilter: 2, // au moins 2 mètres avant de notifier
      ),
    ).listen((Position position) {
      setState(() {
        _currentLocation = LatLng(position.latitude, position.longitude);
        if (_isFollowingUser) {
          _mapController.move(_currentLocation, _mapController.camera.zoom); // Suivre sans changer le zoom actuel
        }
      });
    });
  }

  @override
  void dispose() {
    _positionStreamSubscription?.cancel();
    _pulseController.dispose();
    super.dispose();
  }

  // Quand l'utilisateur déplace la carte manuellement, on arrête le suivi forcé
  void _onPositionChanged(MapCamera position, bool hasGesture) {
    if (hasGesture && _isFollowingUser) {
      setState(() {
        _isFollowingUser = false;
      });
    }
  }

  void _recenterOnUser() {
    setState(() {
      _isFollowingUser = true;
    });
    _mapController.move(_currentLocation, 16.0); // Focus au plus près
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // The Map
        FlutterMap(
          mapController: _mapController,
          options: MapOptions(
            initialCenter: _currentLocation,
            initialZoom: 16.0,
            onPositionChanged: _onPositionChanged, // Détection du geste
          ),
          children: [
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'com.fleettrack.app',
            ),
            ColorFiltered(
              colorFilter: const ColorFilter.matrix([
                -1,  0,  0, 0, 255, // R
                 0, -1,  0, 0, 255, // G
                 0,  0, -1, 0, 255, // B
                 0,  0,  0, 1,   0, // A
              ]),
              child: Container(color: Colors.transparent),
            ),
            if (!_isLoadingLocation)
              MarkerLayer(
                markers: [
                  Marker(
                    point: _currentLocation,
                    width: 80,
                    height: 80,
                    child: AnimatedBuilder(
                      animation: _pulseAnimation,
                      builder: (context, child) {
                        return Center(
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              // Cercle de pulsation semi-transparent
                              Container(
                                width: 80 * _pulseAnimation.value,
                                height: 80 * _pulseAnimation.value,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF9A826).withOpacity(0.3 * (1.5 - _pulseAnimation.value)),
                                  shape: BoxShape.circle,
                                ),
                              ),
                              // Halo intérieur plus prononcé
                              Container(
                                width: 45 * _pulseAnimation.value,
                                height: 45 * _pulseAnimation.value,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF9A826).withOpacity(0.4),
                                  shape: BoxShape.circle,
                                ),
                              ),
                              // Noyau principal opaque (Google Maps style)
                              Container(
                                width: 22,
                                height: 22,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF9A826),
                                  shape: BoxShape.circle,
                                  border: Border.all(color: Colors.white, width: 3),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.4),
                                      blurRadius: 4,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
          ],
        ),

        // Dark Overlay for purely "dark" aesthetic where the map is behind
        IgnorePointer(
          child: Container(
            color: const Color(0xFF0F172A).withOpacity(0.2), // Légèrement plus clair
          ),
        ),

        // Top "En service" pill
        Positioned(
          top: 100,
          left: 0,
          right: 0,
          child: Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B).withOpacity(0.9),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: const Color(0xFF10B981).withOpacity(0.5)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: Color(0xFF10B981),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'En service',
                    style: TextStyle(color: Color(0xFF10B981), fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
          ),
        ),

        // Right side target icon (Recenter)
        Positioned(
          right: 16,
          bottom: 120, // Remonté car on a supprimé la barre de recherche
          child: GestureDetector(
            onTap: _recenterOnUser,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: _isFollowingUser ? const Color(0xFFF9A826) : const Color(0xFF1E293B).withOpacity(0.9),
                borderRadius: BorderRadius.circular(16),
                boxShadow: const [
                  BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, 4)),
                ],
              ),
              child: Icon(
                _isFollowingUser ? Icons.my_location : Icons.location_searching, 
                color: _isFollowingUser ? Colors.white : const Color(0xFFF9A826),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
