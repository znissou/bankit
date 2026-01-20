import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:bankit/models/atm_model.dart';
import 'package:bankit/extensions.dart';
import 'widgets/map_section.dart';
import 'widgets/header_section.dart';
import 'widgets/location_details_section.dart';

class AtmsMapView extends StatefulWidget {
  const AtmsMapView({super.key});

  @override
  State<AtmsMapView> createState() => _AtmsMapViewState();
}

class _AtmsMapViewState extends State<AtmsMapView> {
  final MapController _mapController = MapController();
  AtmModel? _selectedLocation;

  final List<AtmModel> _locations = [
    AtmModel(
      id: '1',
      name: 'Central Branch',
      address: '12 Rue Didouche Mourad, Algiers',
      position: const LatLng(36.7538, 3.0588),
      type: LocationType.bankBranch,
      isOpen: true,
      distance: '0.8 km',
      services: ['Advisor', 'Mortgage', 'Deposit', 'ATM'],
    ),
    AtmModel(
      id: '2',
      name: 'ATM - Sidi Yahia',
      address: 'Sidi Yahia, Hydra',
      position: const LatLng(36.7420, 3.0350),
      type: LocationType.atm,
      isOpen: true,
      distance: '2.4 km',
      services: ['Withdrawal', 'Balance Inquiry'],
    ),
    AtmModel(
      id: '3',
      name: 'ATM - Bab Ezzouar',
      address: 'Centre Commercial, Bab Ezzouar',
      position: const LatLng(36.7210, 3.1900),
      type: LocationType.atm,
      isOpen: true,
      distance: '12.0 km',
      services: ['Withdrawal', '24/7 Access'],
    ),
    AtmModel(
      id: '4',
      name: 'El Biar Branch',
      address: 'Place Kennedy, El Biar',
      position: const LatLng(36.7650, 3.0330),
      type: LocationType.bankBranch,
      isOpen: false,
      distance: '3.1 km',
      services: ['Advisor', 'Business Banking'],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;

    return Scaffold(
      body: Stack(
        children: [
          MapSection(
            mapController: _mapController,
            locations: _locations,
            selectedLocation: _selectedLocation,
            onLocationSelected: _onLocationSelected,
            isDark: isDark,
          ),
          HeaderSection(locationCount: _locations.length),
          if (_selectedLocation != null)
            LocationDetailsSection(
              location: _selectedLocation!,
              onClose: () => setState(() => _selectedLocation = null),
              isDark: isDark,
            ),
          if (_selectedLocation == null)
            Positioned(
              bottom: 30,
              right: 20,
              child: FloatingActionButton(
                onPressed: () {
                  _mapController.move(const LatLng(36.7538, 3.0588), 13.0);
                },
                child: const Icon(Icons.my_location),
              ),
            ),
        ],
      ),
    );
  }

  void _onLocationSelected(AtmModel location) {
    setState(() => _selectedLocation = location);
    _mapController.move(location.position, 15.0);
  }
}
