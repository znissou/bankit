import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:bankit/models/atm_model.dart';
import 'package:bankit/colors.dart';

class MapSection extends StatelessWidget {
  final MapController mapController;
  final List<AtmModel> locations;
  final AtmModel? selectedLocation;
  final Function(AtmModel) onLocationSelected;
  final bool isDark;

  const MapSection({
    super.key,
    required this.mapController,
    required this.locations,
    required this.selectedLocation,
    required this.onLocationSelected,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return FlutterMap(
      mapController: mapController,
      options: MapOptions(
        initialCenter: const LatLng(36.7538, 3.0588),
        initialZoom: 13.0,
        minZoom: 4.0,
        maxZoom: 18.0,
        onTap: (_, __) => selectedLocation != null
            ? onLocationSelected(
                locations.firstWhere((l) => l.id == selectedLocation!.id),
              )
            : null,
      ),
      children: [
        TileLayer(
          urlTemplate: isDark
              ? 'https://{s}.basemaps.cartocdn.com/dark_all/{z}/{x}/{y}{r}.png'
              : 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          subdomains: const ['a', 'b', 'c', 'd'],
          userAgentPackageName: 'com.example.banking_app',
          maxZoom: 19,
          retinaMode: RetinaMode.isHighDensity(context),
        ),
        MarkerLayer(
          markers: locations.map((location) {
            final isSelected = selectedLocation?.id == location.id;
            final isBank = location.type == LocationType.bankBranch;

            return Marker(
              width: isSelected ? 60.0 : 45.0,
              height: isSelected ? 60.0 : 45.0,
              point: location.position,
              child: GestureDetector(
                onTap: () => onLocationSelected(location),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeOutBack,
                  decoration: BoxDecoration(
                    color: isBank
                        ? (isSelected ? AppColors.primary : Colors.white)
                        : (isSelected ? AppColors.accent : Colors.white),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isBank ? AppColors.primary : AppColors.accent,
                      width: 2.5,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.overlayLight(0.25),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Icon(
                    isBank ? Icons.account_balance : Icons.local_atm,
                    color: isBank
                        ? (isSelected ? Colors.white : AppColors.primary)
                        : (isSelected ? Colors.white : AppColors.accent),
                    size: isSelected ? 30 : 22,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
